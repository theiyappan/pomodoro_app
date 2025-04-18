import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/preferences_service.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeMode>(
      builder: (context, themeMode, _) {
        final isDarkMode = themeMode == ThemeMode.dark;

        return IconButton(
          icon: Icon(
            isDarkMode ? Icons.dark_mode : Icons.light_mode,
            color: Theme.of(context).iconTheme.color,
          ),
          onPressed: () async {
            final newMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
            final prefsService = PreferencesService();
            await prefsService.saveIsDarkMode(!isDarkMode);

            // This assumes a ThemeMode value notifier is set up in main.dart
            Provider.of<ValueNotifier<ThemeMode>>(context, listen: false).value = newMode;
          },
        );
      },
    );
  }
}