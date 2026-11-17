import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/storage/app_preferences.dart';
import 'features/home/pages/home_page.dart';
import 'features/onboarding/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppPreferences.init();
  runApp(const RoozanApp());
}

class RoozanApp extends StatefulWidget {
  const RoozanApp({super.key});

  @override
  State<RoozanApp> createState() => _RoozanAppState();
}

class _RoozanAppState extends State<RoozanApp> {
  bool _onboardingCompleted = AppPreferences.onboardingCompleted;
  bool _isDarkMode = AppPreferences.isDarkMode;

  Future<void> _completeOnboarding(String userName) async {
    await AppPreferences.setUserName(userName);
    await AppPreferences.setOnboardingCompleted(true);
    if (mounted) {
      setState(() => _onboardingCompleted = true);
    }
  }

  Future<void> _setDarkMode(bool value) async {
    await AppPreferences.setDarkMode(value);
    if (mounted) {
      setState(() => _isDarkMode = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'روزان',

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      home: _onboardingCompleted
          ? HomePage(isDarkMode: _isDarkMode, onThemeModeChanged: _setDarkMode)
          : OnboardingScreen(onComplete: _completeOnboarding),
    );
  }
}
