import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'utils/theme.dart';
import 'providers/favorability_provider.dart';

void main() {
  runApp(const AstroMeterApp());
}

class AstroMeterApp extends StatelessWidget {
  const AstroMeterApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavorabilityProvider()),
      ],
      child: MaterialApp(
        title: 'Astro Favorability Meter',
        theme: AppTheme.darkTheme,
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
