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
    let channel = FlutterMethodChannel(
      name: "portofolio/links",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "readDark":
        result(UserDefaults.standard.bool(forKey: "dark"))
      case "writeDark":
        UserDefaults.standard.set(call.arguments as? Bool, forKey: "dark")
        result(nil)
      case "openLink":
        guard let text = call.arguments as? String, let url = URL(string: text),
              url.scheme == "https" || url.scheme == "mailto" else {
          result(false)
          return
        }
        UIApplication.shared.open(url, options: [:]) { success in result(success) }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
