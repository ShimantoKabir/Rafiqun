package com.salahcounter.salah_rakat_counter

import android.Manifest
import android.content.pm.PackageManager
import androidx.core.app.ActivityCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val METHOD_CHANNEL = "com.salahcounter/sensors"
        private const val EVENT_CHANNEL = "com.salahcounter/sensor_events"
        private const val CAMERA_PERMISSION_REQUEST_CODE = 4012
    }

    private var sensorEngine: SalahSensorEngine? = null
    private var pendingPermissionResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val engine = SalahSensorEngine(this, this)
        sensorEngine = engine

        EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            EVENT_CHANNEL,
        ).setStreamHandler(engine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            METHOD_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getCapabilities" -> {
                    result.success(engine.getCapabilities())
                }

                "requestCameraPermission" -> {
                    if (engine.hasCameraPermission()) {
                        result.success(true)
                    } else if (pendingPermissionResult != null) {
                        result.error("BUSY", "Camera permission request already in progress", null)
                    } else {
                        pendingPermissionResult = result
                        ActivityCompat.requestPermissions(
                            this,
                            arrayOf(Manifest.permission.CAMERA),
                            CAMERA_PERMISSION_REQUEST_CODE,
                        )
                    }
                }

                "startSensors" -> {
                    val useProximity = call.argument<Boolean>("useProximity") ?: true
                    val useLight = call.argument<Boolean>("useLight") ?: true
                    val useCamera = call.argument<Boolean>("useCamera") ?: true
                    engine.start(
                        enableProximity = useProximity,
                        enableLight = useLight,
                        enableCamera = useCamera,
                    )
                    result.success(engine.getCapabilities())
                }

                "updateConfig" -> {
                    val useProximity = call.argument<Boolean>("useProximity") ?: true
                    val useLight = call.argument<Boolean>("useLight") ?: true
                    val useCamera = call.argument<Boolean>("useCamera") ?: true
                    engine.updateConfig(
                        enableProximity = useProximity,
                        enableLight = useLight,
                        enableCamera = useCamera,
                    )
                    result.success(engine.getCapabilities())
                }

                "stopSensors" -> {
                    engine.stop()
                    result.success(null)
                }

                else -> result.notImplemented()
            }
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == CAMERA_PERMISSION_REQUEST_CODE) {
            val granted =
                grantResults.isNotEmpty() &&
                    grantResults[0] == PackageManager.PERMISSION_GRANTED
            pendingPermissionResult?.success(granted)
            pendingPermissionResult = null
        }
    }

    override fun onResume() {
        super.onResume()
        sensorEngine?.onHostResume()
    }

    override fun onPause() {
        sensorEngine?.onHostPause()
        super.onPause()
    }

    override fun onDestroy() {
        sensorEngine?.onHostPause()
        sensorEngine?.stop()
        sensorEngine = null
        super.onDestroy()
    }
}
