import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main_layout.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const MetaGeminiApp());
}

class MetaGeminiApp extends StatelessWidget {
  const MetaGeminiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meta Gemini',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF000000), // Fond noir pur
        useMaterial3: true,
      ),
      home: const MainLayout(),
    );
  }
}
