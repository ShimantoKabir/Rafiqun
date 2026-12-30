import AVFoundation
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate, FlutterStreamHandler, AVCaptureVideoDataOutputSampleBufferDelegate {
  private var eventSink: FlutterEventSink?
  private var useProximity = true
  private var useCamera = true
  private var captureSession: AVCaptureSession?
  private let cameraQueue = DispatchQueue(label: "com.salahcounter.camera")
  private var latestLuma: Double = -1.0
  private var latestDarkRatio: Double = 0.0
  private var lastCameraEmitMs: Int64 = 0

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let messenger = engineBridge.applicationRegistrar.messenger()
    let methodChannel = FlutterMethodChannel(name: "com.salahcounter/sensors", binaryMessenger: messenger)
    let eventChannel = FlutterEventChannel(name: "com.salahcounter/sensor_events", binaryMessenger: messenger)
    eventChannel.setStreamHandler(self)

    methodChannel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else { return }
      switch call.method {
      case "getCapabilities":
        result(self.capabilities())
      case "requestCameraPermission":
        AVCaptureDevice.requestAccess(for: .video) { granted in
          DispatchQueue.main.async { result(granted) }
        }
      case "startSensors", "updateConfig":
        let args = call.arguments as? [String: Any]
        self.useProximity = args?["useProximity"] as? Bool ?? true
        self.useCamera = args?["useCamera"] as? Bool ?? true
        self.startHardware()
        result(self.capabilities())
      case "stopSensors":
        self.stopHardware()
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  private func capabilities() -> [String: Any] {
    let frontCam = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front)
    let granted = AVCaptureDevice.authorizationStatus(for: .video) == .authorized
    let verName = (Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String) ?? "1.0.0"
    let verBuildStr = (Bundle.main.infoDictionary?["CFBundleVersion"] as? String) ?? "1"
    let verBuild = Int(verBuildStr) ?? 1
    return [
      "hasProximity": true,
      "proximityMaxRange": 5.0,
      "hasLight": false,
      "hasFrontCamera": frontCam != nil,
      "cameraPermissionGranted": granted,
      "cameraBackend": captureSession?.isRunning == true ? "avfoundation" : "none",
      "appVersion": verName,
      "appBuildNumber": verBuild,
    ]
  }

  private func startHardware() {
    stopHardware()
    if useProximity {
      UIDevice.current.isProximityMonitoringEnabled = true
      NotificationCenter.default.addObserver(
        self,
        selector: #selector(onProximityChanged),
        name: UIDevice.proximityStateDidChangeNotification,
        object: nil
      )
    }
    if useCamera && AVCaptureDevice.authorizationStatus(for: .video) == .authorized {
      startFrontCamera()
    }
    emitSnapshot()
  }

  private func stopHardware() {
    NotificationCenter.default.removeObserver(
      self,
      name: UIDevice.proximityStateDidChangeNotification,
      object: nil
    )
    UIDevice.current.isProximityMonitoringEnabled = false
    cameraQueue.async { [weak self] in
      self?.captureSession?.stopRunning()
      self?.captureSession = nil
    }
  }

  @objc private func onProximityChanged() {
    emitSnapshot()
  }

  private func startFrontCamera() {
    cameraQueue.async { [weak self] in
      guard let self = self,
            let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front),
            let input = try? AVCaptureDeviceInput(device: device) else { return }
      let session = AVCaptureSession()
      session.sessionPreset = .low
      if session.canAddInput(input) { session.addInput(input) }

      let output = AVCaptureVideoDataOutput()
      output.videoSettings = [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_420YpCbCr8BiPlanarFullRange]
      output.alwaysDiscardsLateVideoFrames = true
      output.setSampleBufferDelegate(self, queue: self.cameraQueue)
      if session.canAddOutput(output) { session.addOutput(output) }

      self.captureSession = session
      session.startRunning()
      self.emitSnapshot()
    }
  }

  func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
    let nowMs = Int64(Date().timeIntervalSince1970 * 1000)
    if nowMs - lastCameraEmitMs < 90 { return }
    guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
    CVPixelBufferLockBaseAddress(pixelBuffer, .readOnly)
    defer { CVPixelBufferUnlockBaseAddress(pixelBuffer, .readOnly) }

    guard let base = CVPixelBufferGetBaseAddressOfPlane(pixelBuffer, 0) else { return }
    let width = CVPixelBufferGetWidthOfPlane(pixelBuffer, 0)
    let height = CVPixelBufferGetHeightOfPlane(pixelBuffer, 0)
    let bytesPerRow = CVPixelBufferGetBytesPerRowOfPlane(pixelBuffer, 0)
    let ptr = base.assumingMemoryBound(to: UInt8.self)

    var sum: Int64 = 0
    var dark = 0
    var count = 0
    for y in stride(from: 0, to: height, by: 4) {
      let row = y * bytesPerRow
      for x in stride(from: 0, to: width, by: 4) {
        let v = Int(ptr[row + x])
        sum += Int64(v)
        if v < 55 { dark += 1 }
        count += 1
      }
    }
    guard count > 0 else { return }
    lastCameraEmitMs = nowMs
    latestLuma = Double(sum) / Double(count)
    latestDarkRatio = Double(dark) / Double(count)
    emitSnapshot()
  }

  private func emitSnapshot() {
    let payload: [String: Any] = [
      "timestampMs": Int64(Date().timeIntervalSince1970 * 1000),
      "hasProximity": true,
      "proximityEnabled": useProximity,
      "proximityNear": useProximity && UIDevice.current.proximityState,
      "proximityDistanceCm": UIDevice.current.proximityState ? 0.0 : 5.0,
      "proximityMaxRangeCm": 5.0,
      "hasLight": false,
      "lightEnabled": false,
      "ambientLux": -1.0,
      "hasCamera": true,
      "cameraEnabled": useCamera && captureSession?.isRunning == true,
      "cameraLuma": useCamera ? latestLuma : -1.0,
      "cameraDarkRatio": useCamera ? latestDarkRatio : 0.0,
      "cameraBackend": captureSession?.isRunning == true ? "avfoundation" : "none",
    ]
    DispatchQueue.main.async { [weak self] in
      self?.eventSink?(payload)
    }
  }

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    self.eventSink = events
    emitSnapshot()
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    self.eventSink = nil
    return nil
  }
}
