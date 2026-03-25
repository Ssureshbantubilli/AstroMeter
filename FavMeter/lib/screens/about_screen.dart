import 'package:flutter/material.dart';
import '../widgets/disclaimer_widget.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About FavMeter'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App Header
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.public,
                      size: 64,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'FavMeter',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Vedic Astrological Favorability Meter',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'v1.0.0',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // About Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About This App',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'FavMeter is a comprehensive Vedic astrology tool that calculates daily favorability scores based on authentic Panchanga (five-fold) principles. '
                    'It analyzes seven key astrological factors including Tara Bala (Star Strength), Chandra Bala (Moon Strength), and various inauspicious periods '
                    'to provide users with personalized astrological guidance.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.6,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey[300]
                          : Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Features Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Key Features',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildFeatureItem(
                    context,
                    icon: Icons.star,
                    title: '7 Panchanga Factors',
                    description:
                        'Comprehensive analysis including Tara, Chandra, Pada, Abhijit, Rahu, Yama, and Gulika',
                  ),
                  _buildFeatureItem(
                    context,
                    icon: Icons.language,
                    title: 'Sanskrit Names',
                    description:
                        'Display of authentic Indian names (Mesha, Vrishabha, Ashwini, etc.)',
                  ),
                  _buildFeatureItem(
                    context,
                    icon: Icons.info_outline,
                    title: 'Detailed Explanations',
                    description:
                        'Educational information about each astrological factor',
                  ),
                  _buildFeatureItem(
                    context,
                    icon: Icons.brightness_6,
                    title: 'Dark Mode Support',
                    description: 'Comfortable viewing in light and dark themes',
                  ),
                  _buildFeatureItem(
                    context,
                    icon: Icons.phone_iphone,
                    title: 'Responsive Design',
                    description:
                        'Optimized for phones, tablets, and web browsers',
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Panchanga Explanation
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What is Panchanga?',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Panchanga (Sanskrit: पञ्चाङ्ग) means "five limbs" and is a Hindu calendar used in Vedic astrology. '
                    'It divides each day into five components: Tithi (lunar day), Vara (weekday), Nakshatra (star), Yoga (auspicious alignment), and Karana (half-tithi). '
                    'This app focuses on Nakshatra-based analysis with consideration of inauspicious periods (Rahu Kalam, Yamagandam, Gulika Kalam) '
                    'and auspicious windows (Abhijit Muhurta).',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.6,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey[300]
                          : Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Disclaimer Section
              const DisclaimerWidget(initiallyExpanded: false),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
