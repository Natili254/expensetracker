import 'package:flutter/material.dart';
import '../widgets/settings_group_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.darkMode,
    required this.notifications,
    required this.onDarkModeChanged,
    required this.onNotificationsChanged,
  });

  final bool darkMode;
  final bool notifications;
  final ValueChanged<bool> onDarkModeChanged;
  final ValueChanged<bool> onNotificationsChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Settings',
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
          ),
          const Text(
            'Preferences and data management',
            style: TextStyle(fontSize: 28, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 20),
          SettingsGroupCard(
            title: 'APPEARANCE',
            children: [
              SwitchListTile(
                value: darkMode,
                title: const Text('Dark Mode'),
                onChanged: onDarkModeChanged,
              ),
            ],
          ),
          const SizedBox(height: 14),
          SettingsGroupCard(
            title: 'GENERAL',
            children: [
              const ListTile(
                title: Text('Currency'),
                trailing: Text('USD (\$)'),
              ),
              SwitchListTile(
                value: notifications,
                title: const Text('Notifications'),
                onChanged: onNotificationsChanged,
              ),
            ],
          ),
          const SizedBox(height: 14),
          const SettingsGroupCard(
            title: 'DATA MANAGEMENT',
            children: [
              ListTile(
                title: Text('Export CSV'),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                title: Text(
                  'Reset All Data',
                  style: TextStyle(color: Color(0xFFDC2626)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
