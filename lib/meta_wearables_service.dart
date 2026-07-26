import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class MetaWearablesService {
  // Le nom du channel doit correspondre exactement côté Swift
  static const MethodChannel _channel = MethodChannel('com.metagemini.wearables');

  /// Tente de se connecter aux lunettes Ray-Ban Meta
  Future<bool> connect() async {
    try {
      final bool result = await _channel.invokeMethod('connect');
      return result;
    } on PlatformException catch (e) {
      debugPrint("Échec de la connexion aux lunettes : '${e.message}'.");
      return false;
    }
  }

  /// Déconnecte les lunettes
  Future<void> disconnect() async {
    try {
      await _channel.invokeMethod('disconnect');
    } on PlatformException catch (e) {
      debugPrint("Échec de la déconnexion : '${e.message}'.");
    }
  }

  /// Capture une image (frame) depuis la caméra des lunettes
  /// Retourne les données de l'image sous forme de tableau d'octets (Uint8List)
  Future<Uint8List?> captureFrame() async {
    try {
      final Uint8List? frameData = await _channel.invokeMethod('captureFrame');
      return frameData;
    } on PlatformException catch (e) {
      debugPrint("Échec de la capture d'image : '${e.message}'.");
      return null;
    }
  }
}
