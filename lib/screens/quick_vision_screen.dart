import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../meta_wearables_service.dart';
import '../gemini_service.dart';

class QuickVisionScreen extends StatefulWidget {
  const QuickVisionScreen({super.key});

  @override
  State<QuickVisionScreen> createState() => _QuickVisionScreenState();
}

class _QuickVisionScreenState extends State<QuickVisionScreen> {
  final MetaWearablesService _wearablesService = MetaWearablesService();
  late GeminiService _geminiService;
  
  bool _isConnected = false;
  bool _isAnalyzing = false;
  String? _geminiResponse;

  @override
  void initState() {
    super.initState();
    const String apiKey = String.fromEnvironment('GEMINI_API_KEY', defaultValue: '');
    _geminiService = GeminiService(apiKey: apiKey);
    _checkConnection();
  }

  Future<void> _checkConnection() async {
    final connected = await _wearablesService.connect();
    setState(() {
      _isConnected = connected;
    });
  }

  Future<void> _takePhotoAndAnalyze() async {
    if (!_isConnected) return;
    
    setState(() {
      _isAnalyzing = true;
      _geminiResponse = "Capture de l'image en cours...";
    });

    final Uint8List? frame = await _wearablesService.captureFrame();

    if (frame == null) {
      setState(() {
        _geminiResponse = "Erreur: Impossible de capturer l'image.";
        _isAnalyzing = false;
      });
      return;
    }

    setState(() {
      _geminiResponse = "Analyse par Gemini en cours...";
    });

    final String prompt = "Décris ce qui se trouve devant moi de façon concise.";
    final String result = await _geminiService.analyzeImage(frame, prompt);

    setState(() {
      _geminiResponse = result;
      _isAnalyzing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    child: const Text('Close', style: TextStyle(color: Colors.white)),
                  ),
                  const Text('Quick Vision', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.help_outline, color: Colors.white, size: 20),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Main Content Area
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: _isConnected ? _buildConnectedView() : _buildDisconnectedView(),
              ),
            ),
            
            // Bottom Button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton.icon(
                onPressed: _isConnected && !_isAnalyzing ? _takePhotoAndAnalyze : null,
                icon: Icon(Icons.remove_red_eye, color: _isConnected ? Colors.white : Colors.white54),
                label: Text(
                  _isConnected ? "Prendre une photo" : "Glasses Not Connected", 
                  style: TextStyle(fontSize: 16, color: _isConnected ? Colors.white : Colors.white54)
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isConnected ? Colors.blueAccent : Colors.white.withOpacity(0.2),
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
              ),
            ),
            
            // Footer Text
            Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.purple,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.graphic_eq, color: Colors.white, size: 12),
                  ),
                  const SizedBox(width: 8),
                  const Text('Supports Siri and Shortcuts', style: TextStyle(color: Colors.white54, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDisconnectedView() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2E),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.wifi_off, color: Colors.orange, size: 64),
          const SizedBox(height: 16),
          const Text('Glasses Not Connected', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Glasses not connected. Please pair in Meta View first', style: TextStyle(color: Colors.white54, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildConnectedView() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2E),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.3), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_isAnalyzing)
            const CircularProgressIndicator()
          else if (_geminiResponse != null)
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                _geminiResponse!,
                style: const TextStyle(color: Colors.white, fontSize: 18, height: 1.5),
                textAlign: TextAlign.center,
              ),
            )
          else
            const Column(
              children: [
                Icon(Icons.camera_alt, color: Colors.blueAccent, size: 64),
                SizedBox(height: 16),
                Text('Prêt à capturer', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Appuyez sur le bouton ci-dessous', style: TextStyle(color: Colors.white54, fontSize: 14)),
              ],
            )
        ],
      ),
    );
  }
}
