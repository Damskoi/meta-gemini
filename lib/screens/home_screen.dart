import 'package:flutter/material.dart';
import '../widgets/gradient_card.dart';
import 'quick_vision_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
                children: [
                  GradientCard(
                    title: 'Live AI',
                    subtitle: 'Real-time Chat',
                    icon: Icons.psychology,
                    gradientColors: const [Color(0xFF5A75FF), Color(0xFF7B42FF)], // Dégradé Bleu/Violet
                    onTap: () {},
                  ),
                  GradientCard(
                    title: 'Quick Vision',
                    subtitle: 'Siri Voice Trigger',
                    icon: Icons.visibility,
                    gradientColors: const [Color(0xFFD63AF9), Color(0xFF8633F9)], // Dégradé Rose/Violet
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const QuickVisionScreen()),
                      );
                    },
                  ),
                  GradientCard(
                    title: 'Live Translate',
                    subtitle: '18 Languages',
                    icon: Icons.language,
                    gradientColors: const [Color(0xFF0DD6B8), Color(0xFF03A9D1)], // Dégradé Turquoise/Bleu
                    onTap: () {},
                  ),
                  GradientCard(
                    title: 'OpenClaw',
                    subtitle: 'OpenClaw',
                    icon: Icons.link,
                    gradientColors: const [Color(0xFFB142FF), Color(0xFF6732FF)], // Dégradé Violet
                    onTap: () {},
                  ),
                ],
              ),
            ),
            // Bannière RTMP Streaming
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF5F58), Color(0xFFFF9C3A)], // Dégradé Rouge/Orange
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.podcasts, color: Colors.white, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'RTMP Streaming',
                              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text('Experimental', style: TextStyle(fontSize: 10, color: Colors.white)),
                            )
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'YouTube · Twitch · Bilibili',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.white),
                ],
              ),
            ),
            const SizedBox(height: 110), // Espace pour la navbar en bas
          ],
        ),
      ),
    );
  }
}
