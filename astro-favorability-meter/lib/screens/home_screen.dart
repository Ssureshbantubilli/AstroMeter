/// Home screen - main favorability meter display

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vibration/vibration.dart';
import '../widgets/favorability_meter.dart';
import '../widgets/custom_button.dart';
import '../providers/favorability_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  void _onCheckAlignment(BuildContext context) async {
    // Trigger vibration
    await Vibration.vibrate(duration: 100);

    // Recalculate through provider
    context.read<FavorabilityProvider>().calculateFavorability();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.grey[900]!,
              Colors.grey[800]!,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  children: [
                    Text(
                      'Astro Favorability Meter',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Check your planetary alignment',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),

              // Favorability Meter with Provider
              Consumer<FavorabilityProvider>(
                builder: (context, provider, _) {
                  return FavorabilityMeter(
                    score: provider.favorabilityResult?.score ?? 50,
                    status: provider.favorabilityResult?.statusColor ?? '#FFA500',
                    isAnimating: provider.isLoading,
                  );
                },
              ),

              // Button
              Padding(
                padding: const EdgeInsets.only(bottom: 48),
                child: CustomButton(
                  label: 'Check My Alignment Now',
                  onPressed: () => _onCheckAlignment(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
