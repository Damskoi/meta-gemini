import 'package:flutter/material.dart';
import '../meta_wearables_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final MetaWearablesService _wearablesService = MetaWearablesService();
  bool _isConnected = false;

  Future<void> _toggleConnection() async {
    if (_isConnected) {
      await _wearablesService.disconnect();
      setState(() {
        _isConnected = false;
      });
    } else {
      final success = await _wearablesService.connect();
      setState(() {
        _isConnected = success;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        children: [
          const Text(
            'Settings',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 24),
          const Text(
            'Device Management',
            style: TextStyle(color: Colors.white54, fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildDeviceCard(),
          const SizedBox(height: 24),
          const Text(
            'AI Settings',
            style: TextStyle(color: Colors.white54, fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildSettingsGroup([
            _buildSettingsTile(Icons.language, 'App Language', 'English'),
            _buildSettingsTile(Icons.api, 'API Provider', 'Google AI Studio'),
            _buildSettingsTile(Icons.memory, 'Model Settings', 'gemini-1.5-flash'),
            _buildSettingsTile(Icons.translate, 'Output Language', 'Français'),
            _buildSettingsTile(
              Icons.vpn_key, 
              'API Key Management', 
              'Configured', 
              valueColor: Colors.green,
            ),
            _buildSettingsTile(Icons.videocam, 'Video Quality', 'Standard'),
            _buildSettingsTile(Icons.visibility, 'Vision Settings', 'Standard Mode'),
          ]),
          const SizedBox(height: 120), // Espace pour Navbar
        ],
      ),
    );
  }

  Widget _buildDeviceCard() {
    return GestureDetector(
      onTap: _toggleConnection,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C1E),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.remove_red_eye, color: Colors.blueAccent),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Ray-Ban Meta', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    _isConnected ? 'Connected' : 'Not Connected',
                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                ],
              ),
            ),
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: _isConnected ? Colors.green : Colors.grey,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(List<Widget> tiles) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: tiles,
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, String value, {Color? valueColor}) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: TextStyle(color: valueColor ?? Colors.white54, fontSize: 14)),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: Colors.white30, size: 20),
        ],
      ),
    );
  }
}
