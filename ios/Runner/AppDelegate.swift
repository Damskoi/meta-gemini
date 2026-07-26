import Flutter
import UIKit
// import MetaWearablesSDK // (À décommenter une fois le SDK ajouté)

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
      
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let wearablesChannel = FlutterMethodChannel(name: "com.metagemini.wearables",
                                              binaryMessenger: controller.binaryMessenger)
    
    wearablesChannel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
        
      switch call.method {
      case "connect":
          self.connectToGlasses(result: result)
      case "disconnect":
          self.disconnectGlasses(result: result)
      case "captureFrame":
          self.captureFrame(result: result)
      default:
          result(FlutterMethodNotImplemented)
      }
    })
      
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func connectToGlasses(result: FlutterResult) {
      // TODO: Implémenter l'appel au SDK Meta pour se connecter
      // MetaWearables.shared.connect()
      print("iOS: Demande de connexion aux lunettes")
      // Simulation d'un succès
      result(true)
  }
  
  private func disconnectGlasses(result: FlutterResult) {
      // TODO: Implémenter l'appel au SDK Meta
      // MetaWearables.shared.disconnect()
      print("iOS: Demande de déconnexion")
      result(nil)
  }
  
  private func captureFrame(result: FlutterResult) {
      // TODO: Implémenter l'appel au SDK Meta pour récupérer l'image
      print("iOS: Demande de capture d'image")
      
      // Simulation: En production, convertir UIImage en Data :
      // if let data = capturedImage.jpegData(compressionQuality: 0.8) {
      //     result(FlutterStandardTypedData(bytes: data))
      // }
      
      result(nil) // Renvoie null à Flutter en attendant la vraie implémentation
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
