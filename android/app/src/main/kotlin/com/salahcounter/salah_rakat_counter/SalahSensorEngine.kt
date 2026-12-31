package com.salahcounter.salah_rakat_counter

import android.Manifest
import android.annotation.SuppressLint
import android.content.Context
import android.content.pm.PackageManager
import android.graphics.ImageFormat
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.hardware.camera2.CameraCaptureSession
import android.hardware.camera2.CameraCharacteristics
import android.hardware.camera2.CameraDevice
import android.hardware.camera2.CameraManager
import android.hardware.camera2.CaptureRequest
import android.media.Image
import android.media.ImageReader
import android.os.Handler
import android.os.HandlerThread
import android.os.Looper
import android.util.Size
import androidx.camera.camera2.interop.Camera2Interop
import androidx.camera.core.CameraSelector
import androidx.camera.core.ImageAnalysis
import androidx.camera.core.ImageProxy
import androidx.camera.core.resolutionselector.ResolutionSelector
import androidx.camera.core.resolutionselector.ResolutionStrategy
import androidx.camera.lifecycle.ProcessCameraProvider
import androidx.core.content.ContextCompat
import androidx.lifecycle.LifecycleOwner
import io.flutter.plugin.common.EventChannel
import java.nio.ByteBuffer
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors
import kotlin.math.min

/**
 * Multi-sensor hardware engine combining:
 *  1. Sensor.TYPE_PROXIMITY
 *  2. Sensor.TYPE_LIGHT
 *  3. Front-facing CameraX (with Camera2 interop & direct Camera2 fallback) luminance analyzer
 *
 * Designed for a phone placed flat face-up in the center of the prayer mat
 * (between Feet and Head) to detect Sujud canopy occlusion hands-free.
 */
class SalahSensorEngine(
    private val context: Context,
    private val lifecycleOwner: LifecycleOwner,
) : SensorEventListener, EventChannel.StreamHandler {

    private val sensorManager =
        context.getSystemService(Context.SENSOR_SERVICE) as SensorManager
    private val cameraManager =
        context.getSystemService(Context.CAMERA_SERVICE) as CameraManager
    private val mainHandler = Handler(Looper.getMainLooper())

    private val proximitySensor: Sensor? =
        sensorManager.getDefaultSensor(Sensor.TYPE_PROXIMITY)
    private val lightSensor: Sensor? =
        sensorManager.getDefaultSensor(Sensor.TYPE_LIGHT)

    private var eventSink: EventChannel.EventSink? = null

    private var useProximity: Boolean = true
    private var useLight: Boolean = true
    private var useCamera: Boolean = true
    private var isRunning: Boolean = false
    private var isPassiveLightRegistered: Boolean = false

    // Latest sensor readings
    private var proximityNear: Boolean = false
    private var proximityDistanceCm: Double = -1.0
    private val proximityMaxRangeCm: Double =
        proximitySensor?.maximumRange?.toDouble() ?: 5.0

    private var ambientLux: Double = -1.0
    private var cameraLuma: Double = -1.0
    private var cameraDarkRatio: Double = 0.0
    private var activeCameraBackend: String = "none"

    // CameraX state
    private var cameraProvider: ProcessCameraProvider? = null
    private var cameraExecutor: ExecutorService? = null
    private var lastCameraEmitMs: Long = 0L

    // Direct Camera2 fallback state
    private var camera2Thread: HandlerThread? = null
    private var camera2Handler: Handler? = null
    private var camera2Device: CameraDevice? = null
    private var camera2Session: CameraCaptureSession? = null
    private var camera2Reader: ImageReader? = null

    fun getCapabilities(): Map<String, Any> {
        val hasFrontCamera = findFrontCameraId() != null
        val cameraGranted = hasCameraPermission()
        val pkgInfo = try {
            context.packageManager.getPackageInfo(context.packageName, 0)
        } catch (_: Throwable) {
            null
        }
        val verName = pkgInfo?.versionName ?: "1.0.0"
        val verCode = if (pkgInfo != null) {
            androidx.core.content.pm.PackageInfoCompat.getLongVersionCode(pkgInfo).toInt()
        } else {
            1
        }
        return mapOf(
            "hasProximity" to (proximitySensor != null),
            "proximityMaxRange" to proximityMaxRangeCm,
            "hasLight" to (lightSensor != null),
            "hasFrontCamera" to hasFrontCamera,
            "cameraPermissionGranted" to cameraGranted,
            "cameraBackend" to activeCameraBackend,
            "appVersion" to verName,
            "appBuildNumber" to verCode,
        )
    }

    fun hasCameraPermission(): Boolean {
        return ContextCompat.checkSelfPermission(
            context,
            Manifest.permission.CAMERA,
        ) == PackageManager.PERMISSION_GRANTED
    }

    fun start(
        enableProximity: Boolean,
        enableLight: Boolean,
        enableCamera: Boolean,
    ) {
        useProximity = enableProximity
        useLight = enableLight
        useCamera = enableCamera

        isPassiveLightRegistered = false
        stopHardware()
        isRunning = true

        if (useProximity && proximitySensor != null) {
            sensorManager.registerListener(
                this,
                proximitySensor,
                SensorManager.SENSOR_DELAY_NORMAL,
            )
        }

        if (useLight && lightSensor != null) {
            sensorManager.registerListener(
                this,
                lightSensor,
                SensorManager.SENSOR_DELAY_GAME,
            )
        }

        if (useCamera && hasCameraPermission() && findFrontCameraId() != null) {
            startCameraXWithCamera2Fallback()
        } else {
            activeCameraBackend = "none"
            cameraLuma = -1.0
            cameraDarkRatio = 0.0
        }

        emitSnapshot()
    }

    fun updateConfig(
        enableProximity: Boolean,
        enableLight: Boolean,
        enableCamera: Boolean,
    ) {
        if (!isRunning) {
            useProximity = enableProximity
            useLight = enableLight
            useCamera = enableCamera
            if (useLight) {
                startPassiveLightMonitoringIfIdle()
            } else {
                stopPassiveLightMonitoring()
            }
            return
        }
        start(enableProximity, enableLight, enableCamera)
    }

    fun stop() {
        isRunning = false
        stopHardware()
        startPassiveLightMonitoringIfIdle()
    }

    fun onHostResume() {
        startPassiveLightMonitoringIfIdle()
    }

    fun onHostPause() {
        if (!isRunning) {
            stopPassiveLightMonitoring()
        }
    }

    private fun startPassiveLightMonitoringIfIdle() {
        if (!isRunning && eventSink != null && useLight && lightSensor != null && !isPassiveLightRegistered) {
            isPassiveLightRegistered = sensorManager.registerListener(
                this,
                lightSensor,
                SensorManager.SENSOR_DELAY_NORMAL,
            )
        }
    }

    private fun stopPassiveLightMonitoring() {
        if (isPassiveLightRegistered && lightSensor != null) {
            sensorManager.unregisterListener(this, lightSensor)
        }
        isPassiveLightRegistered = false
    }

    private fun stopHardware() {
        isPassiveLightRegistered = false
        sensorManager.unregisterListener(this)
        stopCameraX()
        stopCamera2Fallback()
        activeCameraBackend = "none"
    }

    @androidx.annotation.OptIn(androidx.camera.camera2.interop.ExperimentalCamera2Interop::class)
    private fun startCameraXWithCamera2Fallback() {
        val executor = Executors.newSingleThreadExecutor()
        cameraExecutor = executor
        val providerFuture = ProcessCameraProvider.getInstance(context)

        providerFuture.addListener({
            if (!isRunning || !useCamera) return@addListener
            try {
                val provider = providerFuture.get()
                cameraProvider = provider
                provider.unbindAll()

                val resolutionSelector = ResolutionSelector.Builder()
                    .setResolutionStrategy(
                        ResolutionStrategy(
                            Size(176, 144),
                            ResolutionStrategy.FALLBACK_RULE_CLOSEST_HIGHER_THEN_LOWER,
                        ),
                    )
                    .build()

                val analysisBuilder = ImageAnalysis.Builder()
                    .setResolutionSelector(resolutionSelector)
                    .setBackpressureStrategy(ImageAnalysis.STRATEGY_KEEP_ONLY_LATEST)
                    .setOutputImageFormat(ImageAnalysis.OUTPUT_IMAGE_FORMAT_YUV_420_888)

                // Keep auto-exposure responsive without boosting dark frames artificially
                Camera2Interop.Extender(analysisBuilder).setCaptureRequestOption(
                    CaptureRequest.CONTROL_AE_MODE,
                    CaptureRequest.CONTROL_AE_MODE_ON,
                )

                val imageAnalysis = analysisBuilder.build()
                imageAnalysis.setAnalyzer(executor) { proxy ->
                    analyzeCameraXFrame(proxy)
                }

                val selector = CameraSelector.Builder()
                    .requireLensFacing(CameraSelector.LENS_FACING_FRONT)
                    .build()

                provider.bindToLifecycle(lifecycleOwner, selector, imageAnalysis)
                activeCameraBackend = "camerax"
                emitSnapshot()
            } catch (_: Throwable) {
                stopCameraX()
                startCamera2Fallback()
            }
        }, ContextCompat.getMainExecutor(context))
    }

    private fun analyzeCameraXFrame(image: ImageProxy) {
        try {
            val now = System.currentTimeMillis()
            if (now - lastCameraEmitMs < 85L) {
                return
            }
            val plane = image.planes.firstOrNull() ?: return
            val metrics = computeLumaMetrics(plane.buffer)
            lastCameraEmitMs = now
            cameraLuma = metrics.first
            cameraDarkRatio = metrics.second
            emitSnapshot()
        } finally {
            image.close()
        }
    }

    @SuppressLint("MissingPermission")
    private fun startCamera2Fallback() {
        val frontId = findFrontCameraId() ?: return
        if (!hasCameraPermission()) return

        try {
            val thread = HandlerThread("SalahCamera2Analyzer").also { it.start() }
            val handler = Handler(thread.looper)
            camera2Thread = thread
            camera2Handler = handler

            val reader = ImageReader.newInstance(176, 144, ImageFormat.YUV_420_888, 2)
            camera2Reader = reader
            reader.setOnImageAvailableListener({ r ->
                val img: Image = r.acquireLatestImage() ?: return@setOnImageAvailableListener
                try {
                    val now = System.currentTimeMillis()
                    if (now - lastCameraEmitMs >= 85L) {
                        val buffer = img.planes.firstOrNull()?.buffer
                        if (buffer != null) {
                            val metrics = computeLumaMetrics(buffer)
                            lastCameraEmitMs = now
                            cameraLuma = metrics.first
                            cameraDarkRatio = metrics.second
                            emitSnapshot()
                        }
                    }
                } finally {
                    img.close()
                }
            }, handler)

            cameraManager.openCamera(frontId, object : CameraDevice.StateCallback() {
                override fun onOpened(camera: CameraDevice) {
                    if (!isRunning || !useCamera) {
                        camera.close()
                        return
                    }
                    camera2Device = camera
                    createCamera2Session(camera, reader, handler)
                }

                override fun onDisconnected(camera: CameraDevice) {
                    camera.close()
                    camera2Device = null
                }

                override fun onError(camera: CameraDevice, error: Int) {
                    camera.close()
                    camera2Device = null
                }
            }, handler)
        } catch (_: Throwable) {
            stopCamera2Fallback()
        }
    }

    @Suppress("DEPRECATION")
    private fun createCamera2Session(
        camera: CameraDevice,
        reader: ImageReader,
        handler: Handler,
    ) {
        try {
            val requestBuilder =
                camera.createCaptureRequest(CameraDevice.TEMPLATE_PREVIEW).apply {
                    addTarget(reader.surface)
                    set(CaptureRequest.CONTROL_AE_MODE, CaptureRequest.CONTROL_AE_MODE_ON)
                }

            camera.createCaptureSession(
                listOf(reader.surface),
                object : CameraCaptureSession.StateCallback() {
                    override fun onConfigured(session: CameraCaptureSession) {
                        if (!isRunning || !useCamera) return
                        camera2Session = session
                        activeCameraBackend = "camera2"
                        try {
                            session.setRepeatingRequest(
                                requestBuilder.build(),
                                null,
                                handler,
                            )
                            emitSnapshot()
                        } catch (_: Throwable) {
                        }
                    }

                    override fun onConfigureFailed(session: CameraCaptureSession) {}
                },
                handler,
            )
        } catch (_: Throwable) {
        }
    }

    private fun computeLumaMetrics(buffer: ByteBuffer): Pair<Double, Double> {
        buffer.rewind()
        val limit = buffer.remaining()
        if (limit <= 0) return Pair(-1.0, 0.0)

        var sum = 0L
        var darkPixels = 0
        var samples = 0
        val step = 8
        var idx = 0
        while (idx < limit) {
            val y = buffer.get(idx).toInt() and 0xFF
            sum += y
            if (y < 55) {
                darkPixels++
            }
            samples++
            idx += step
        }

        if (samples == 0) return Pair(-1.0, 0.0)
        val avgLuma = sum.toDouble() / samples.toDouble()
        val darkRatio = darkPixels.toDouble() / samples.toDouble()
        return Pair(avgLuma, darkRatio)
    }

    private fun stopCameraX() {
        try {
            cameraProvider?.unbindAll()
        } catch (_: Throwable) {
        }
        cameraProvider = null
        cameraExecutor?.shutdownNow()
        cameraExecutor = null
    }

    private fun stopCamera2Fallback() {
        try {
            camera2Session?.close()
        } catch (_: Throwable) {
        }
        camera2Session = null

        try {
            camera2Device?.close()
        } catch (_: Throwable) {
        }
        camera2Device = null

        try {
            camera2Reader?.close()
        } catch (_: Throwable) {
        }
        camera2Reader = null

        try {
            camera2Thread?.quitSafely()
        } catch (_: Throwable) {
        }
        camera2Thread = null
        camera2Handler = null
    }

    private fun findFrontCameraId(): String? {
        return try {
            cameraManager.cameraIdList.firstOrNull { id ->
                val chars = cameraManager.getCameraCharacteristics(id)
                chars.get(CameraCharacteristics.LENS_FACING) ==
                    CameraCharacteristics.LENS_FACING_FRONT
            }
        } catch (_: Throwable) {
            null
        }
    }

    override fun onSensorChanged(event: SensorEvent?) {
        val sensorEvent = event ?: return
        when (sensorEvent.sensor.type) {
            Sensor.TYPE_PROXIMITY -> {
                val distance = sensorEvent.values.firstOrNull()?.toDouble() ?: return
                val threshold = min(5.0, proximityMaxRangeCm * 0.9)
                proximityDistanceCm = distance
                proximityNear = distance < threshold
                emitSnapshot()
            }

            Sensor.TYPE_LIGHT -> {
                val lux = sensorEvent.values.firstOrNull()?.toDouble() ?: return
                ambientLux = lux
                emitSnapshot()
            }
        }
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}

    private fun emitSnapshot() {
        val payload = mapOf(
            "timestampMs" to System.currentTimeMillis(),
            "hasProximity" to (proximitySensor != null),
            "proximityEnabled" to (useProximity && proximitySensor != null),
            "proximityNear" to (useProximity && proximityNear),
            "proximityDistanceCm" to proximityDistanceCm,
            "proximityMaxRangeCm" to proximityMaxRangeCm,
            "hasLight" to (lightSensor != null),
            "lightEnabled" to (useLight && lightSensor != null),
            "ambientLux" to if (useLight) ambientLux else -1.0,
            "hasCamera" to (findFrontCameraId() != null),
            "cameraEnabled" to (useCamera && activeCameraBackend != "none"),
            "cameraLuma" to if (useCamera) cameraLuma else -1.0,
            "cameraDarkRatio" to if (useCamera) cameraDarkRatio else 0.0,
            "cameraBackend" to activeCameraBackend,
        )

        mainHandler.post {
            eventSink?.success(payload)
        }
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        eventSink = events
        startPassiveLightMonitoringIfIdle()
        emitSnapshot()
    }

    override fun onCancel(arguments: Any?) {
        eventSink = null
        if (!isRunning) {
            stopPassiveLightMonitoring()
        }
    }
}
