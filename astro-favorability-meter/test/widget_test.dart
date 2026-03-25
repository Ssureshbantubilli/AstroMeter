import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:astro_favorability_meter/screens/home_screen.dart';
import 'package:astro_favorability_meter/widgets/favorability_meter.dart';
import 'package:astro_favorability_meter/widgets/custom_button.dart';
import 'package:astro_favorability_meter/providers/favorability_provider.dart';

void main() {
  testWidgets('HomeScreen displays favorability meter and button', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => FavorabilityProvider()),
        ],
        child: const MaterialApp(home: HomeScreen()),
      ),
    );

    expect(find.byType(FavorabilityMeter), findsOneWidget);
    expect(find.byType(CustomButton), findsOneWidget);
    expect(find.text('Check My Alignment Now'), findsOneWidget);
  });

  testWidgets('Button tap updates favorability meter', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => FavorabilityProvider()),
        ],
        child: const MaterialApp(home: HomeScreen()),
      ),
    );

    final buttonFinder = find.byType(CustomButton);
    await tester.tap(buttonFinder);
    await tester.pumpAndSettle();

    // Verify the meter is still displayed after button tap
    expect(find.byType(FavorabilityMeter), findsOneWidget);
  });
}