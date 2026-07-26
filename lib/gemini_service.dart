import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter/foundation.dart';

class GeminiService {
  final GenerativeModel _model;

  GeminiService({required String apiKey})
      : _model = GenerativeModel(
          model: 'gemini-1.5-flash', // Flash est très rapide pour l'analyse d'images
          apiKey: apiKey,
        );

  /// Analyse une image provenant des lunettes avec un prompt spécifique
  Future<String> analyzeImage(Uint8List imageBytes, String prompt) async {
    try {
      // Convertit l'image brute en format compréhensible par Gemini
      final imagePart = DataPart('image/jpeg', imageBytes);
      
      final response = await _model.generateContent([
        Content.multi([TextPart(prompt), imagePart])
      ]);
      
      return response.text ?? "Aucune réponse générée par l'IA.";
    } catch (e) {
      debugPrint("Erreur Gemini: $e");
      return "Erreur lors de l'analyse de l'image : $e";
    }
  }
}
