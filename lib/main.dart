import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/main_layout.dart';

void main() {
  runApp(const CityTripApp());
}

class CityTripApp extends StatelessWidget {
  const CityTripApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'CityTrip',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: currentMode,
          home: const MainLayout(),
        );
      },
    );
  }
}
