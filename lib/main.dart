import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'meta_wearables_service.dart';
import 'gemini_service.dart';

void main() {
  runApp(const MetaGeminiApp());
}

class MetaGeminiApp extends StatelessWidget {
  const MetaGeminiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meta Gemini',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.blueAccent,
        scaffoldBackgroundColor: const Color(0xFF121212),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final MetaWearablesService _wearablesService = MetaWearablesService();
  late GeminiService _geminiService;

  bool _isConnected = false;
  bool _isAnalyzing = false;
  String _geminiResponse = "En attente d'une analyse...";
  
  // La clé API est lue depuis les variables d'environnement (sécurisé)
  static const String _geminiApiKey = String.fromEnvironment('GEMINI_API_KEY', defaultValue: '');

  @override
  void initState() {
    super.initState();
    _geminiService = GeminiService(apiKey: _geminiApiKey);
    if (_geminiApiKey.isEmpty) {
      _geminiResponse = "⚠️ Clé API Gemini manquante dans l'environnement !";
    }
    _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    await [
      Permission.bluetooth,
      Permission.bluetoothConnect,
      Permission.camera,
      Permission.microphone
    ].request();
  }

  Future<void> _toggleConnection() async {
    if (_isConnected) {
      await _wearablesService.disconnect();
      setState(() {
        _isConnected = false;
        _geminiResponse = "Lunettes déconnectées.";
      });
    } else {
      final success = await _wearablesService.connect();
      setState(() {
        _isConnected = success;
        _geminiResponse = success ? "Connecté aux Ray-Ban !" : "Échec de la connexion.";
      });
    }
  }

  Future<void> _analyzeView() async {
    if (!_isConnected) return;
    
    setState(() {
      _isAnalyzing = true;
      _geminiResponse = "Capture de l'image en cours...";
    });

    // 1. Capture de l'image via les lunettes
    final Uint8List? frame = await _wearablesService.captureFrame();

    if (frame == null) {
      setState(() {
        _geminiResponse = "Impossible de récupérer l'image des lunettes.";
        _isAnalyzing = false;
      });
      return;
    }

    setState(() {
      _geminiResponse = "Analyse par Gemini en cours...";
    });

    // 2. Envoi à Gemini
    final String prompt = "Tu vois le monde à travers mes lunettes intelligentes. Décris ce qui se trouve devant moi de façon concise.";
    final String result = await _geminiService.analyzeImage(frame, prompt);

    setState(() {
      _geminiResponse = result;
      _isAnalyzing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ray-Ban x Gemini"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(_isConnected ? Icons.bluetooth_connected : Icons.bluetooth_disabled),
            color: _isConnected ? Colors.blueAccent : Colors.grey,
            onPressed: _toggleConnection,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            // Zone de réponse
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white12),
              ),
              child: _isAnalyzing 
                ? const Center(child: CircularProgressIndicator())
                : Text(
                    _geminiResponse,
                    style: const TextStyle(fontSize: 18, height: 1.5),
                    textAlign: TextAlign.center,
                  ),
            ),
            const Spacer(),
            // Bouton principal
            ElevatedButton.icon(
              icon: const Icon(Icons.remove_red_eye, size: 28),
              label: const Text("Que vois-je ?", style: TextStyle(fontSize: 20)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
                backgroundColor: _isConnected ? Colors.blueAccent : Colors.grey[800],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: (_isConnected && !_isAnalyzing) ? _analyzeView : null,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
