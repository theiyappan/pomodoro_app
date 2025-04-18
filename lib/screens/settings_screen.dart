// lib/screens/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pomodoro_provider.dart';
import '../utils/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: Consumer<PomodoroProvider>(
        builder: (context, provider, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader(context, 'Timer Duration'),
              _buildDurationSetting(
                context: context,
                title: 'Focus Duration',
                value: provider.focusDuration,
                min: 1,
                max: 60,
                onChanged: (value) {
                  provider.updateSettings(focusDuration: value);
                },
              ),
              _buildDurationSetting(
                context: context,
                title: 'Short Break Duration',
                value: provider.breakDuration,
                min: 1,
                max: 30,
                onChanged: (value) {
                  provider.updateSettings(breakDuration: value);
                },
              ),
              _buildDurationSetting(
                context: context,
                title: 'Long Break Duration',
                value: provider.longBreakDuration,
                min: 5,
                max: 45,
                onChanged: (value) {
                  provider.updateSettings(longBreakDuration: value);
                },
              ),
              const SizedBox(height: 20),

              _buildSectionHeader(context, 'Timer Behavior'),
              _buildSwitchSetting(
                context: context,
                title: 'Enable Long Breaks',
                subtitle: 'Take longer breaks after 4 focus sessions',
                value: provider.enableLongBreak,
                onChanged: (value) {
                  provider.updateSettings(enableLongBreak: value);
                },
              ),
              _buildSwitchSetting(
                context: context,
                title: 'Auto-start Breaks',
                subtitle: 'Automatically start break timers',
                value: provider.autoStartBreaks,
                onChanged: (value) {
                  provider.updateSettings(autoStartBreaks: value);
                },
              ),
              _buildSwitchSetting(
                context: context,
                title: 'Auto-start Focus',
                subtitle: 'Automatically start focus timers after breaks',
                value: provider.autoStartFocus,
                onChanged: (value) {
                  provider.updateSettings(autoStartFocus: value);
                },
              ),
              const SizedBox(height: 20),

              _buildSectionHeader(context, 'Notifications'),
              _buildSwitchSetting(
                context: context,
                title: 'Sound',
                subtitle: 'Play sound when timer completes',
                value: provider.enableSound,
                onChanged: (value) {
                  provider.updateSettings(enableSound: value);
                },
              ),
              _buildSwitchSetting(
                context: context,
                title: 'Vibration',
                subtitle: 'Vibrate when timer completes',
                value: provider.enableVibration,
                onChanged: (value) {
                  provider.updateSettings(enableVibration: value);
                },
              ),
              const SizedBox(height: 20),

              _buildSectionHeader(context, 'About'),
              ListTile(
                leading: Icon(
                  Icons.info_outline,
                  color: Theme.of(context).primaryColor,
                ),
                title: const Text('Version'),
                subtitle: const Text('1.0.0'),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildDurationSetting({
    required BuildContext context,
    required String title,
    required int value,
    required int min,
    required int max,
    required Function(int) onChanged,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$value minutes',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildDurationButton(
                      icon: Icons.remove,
                      onPressed: value > min
                          ? () => onChanged(value - 1)
                          : null,
                    ),
                    const SizedBox(width: 16),
                    _buildDurationButton(
                      icon: Icons.add,
                      onPressed: value < max
                          ? () => onChanged(value + 1)
                          : null,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: Theme.of(context).primaryColor,
                inactiveTrackColor: Theme.of(context).primaryColor.withOpacity(0.2),
                thumbColor: Theme.of(context).primaryColor,
                overlayColor: Theme.of(context).primaryColor.withOpacity(0.1),
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
              ),
              child: Slider(
                min: min.toDouble(),
                max: max.toDouble(),
                value: value.toDouble(),
                divisions: max - min,
                onChanged: (newValue) {
                  onChanged(newValue.toInt());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDurationButton({
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: onPressed == null
            ? Colors.grey.withOpacity(0.3)
            : AppTheme.primaryLight.withOpacity(0.1),
      ),
      child: IconButton(
        icon: Icon(
          icon,
          color: onPressed == null
              ? Colors.grey
              : AppTheme.primaryLight,
        ),
        onPressed: onPressed,
        padding: const EdgeInsets.all(4),
        constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
      ),
    );
  }

  Widget _buildSwitchSetting({
    required BuildContext context,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      value: value,
      onChanged: onChanged,
      activeColor: Theme.of(context).primaryColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}