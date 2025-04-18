// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'providers/pomodoro_provider.dart';
import 'screens/home_screen.dart';
import 'services/preferences_service.dart';
import 'utils/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize preferences service
  final prefsService = PreferencesService();
  await prefsService.init();

  // Set preferred orientation
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late ValueNotifier<ThemeMode> _themeNotifier;
  final PreferencesService _prefsService = PreferencesService();

  @override
  void initState() {
    super.initState();

    // Initialize theme mode
    final isDarkMode = _prefsService.getIsDarkMode();
    _themeNotifier = ValueNotifier(
      isDarkMode ? ThemeMode.dark : ThemeMode.light,
    );
  }

  @override
  void dispose() {
    _themeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) {
            final provider = PomodoroProvider();
            provider.initialize();
            return provider;
          },
        ),
        ChangeNotifierProvider.value(
          value: _themeNotifier,
        ),
        Provider<ThemeMode>.value(
          value: _themeNotifier.value,
        ),
      ],
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: _themeNotifier,
        builder: (context, themeMode, _) {
          return MaterialApp(
            title: 'Pomodoro Timer',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            debugShowCheckedModeBanner: false,
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}