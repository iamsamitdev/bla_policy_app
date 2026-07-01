import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    // ── Platform Channel (Native iOS) — channel "com.bla.policy/device" ──
    // ใช้ messenger จาก registrar ของ pluginRegistry (รูปแบบ implicit engine ใหม่ของ Flutter)
    // หมายเหตุ: ถ้า API ต่างจากนี้ในเวอร์ชัน Flutter ที่ใช้ ให้ปรับวิธีดึง binaryMessenger
    if let messenger = engineBridge.pluginRegistry
      .registrar(forPlugin: "com.bla.policy/device")?.messenger() {
      let channel = FlutterMethodChannel(
        name: "com.bla.policy/device",
        binaryMessenger: messenger
      )
      channel.setMethodCallHandler { (call, result) in
        switch call.method {
        case "getDeviceId":
          let id = UIDevice.current.identifierForVendor?.uuidString ?? "unknown"
          result("IOS-\(UIDevice.current.model)-\(id)")
        case "authenticateBiometric":
          // สาธิต: คืน true ทันที
          // production จริงให้ใช้ LocalAuthentication (LAContext.evaluatePolicy)
          // แล้วเรียก result(true/false) ใน callback บน main thread
          result(true)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
    }
  }
}
