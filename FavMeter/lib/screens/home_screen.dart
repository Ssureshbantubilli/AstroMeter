import 'package:flutter/material.dart';
import '../models/panchanga_mapping.dart';
import '../models/display_names.dart';
import '../logic/favorability_controller.dart';
import '../utils/responsive_layout.dart';
import '../utils/validation_utils.dart';
import '../utils/score_explanation.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(ThemeMode)? onThemeChanged;

  const HomeScreen({super.key, this.onThemeChanged});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late String selectedRashi;
  late String selectedNakshatra;
  late int selectedPada;
  bool includePada = false;

  late int favorabilityScore;
  late FavorabilityStatus status;
  late Map<String, dynamic> scoreBreakdown;
  String? errorMessage;

  late AnimationController _meterAnimationController;
  late Animation<double> _meterAnimation;

  @override
  void initState() {
    super.initState();
    // Initialize with first valid selections from mapping
    selectedRashi = RashiNakshatraMapping.allRashis.first;
    final validNakshatras = RashiNakshatraMapping.getNakshatrasForRashi(
      selectedRashi,
    );
    selectedNakshatra = validNakshatras.isNotEmpty ? validNakshatras.first : '';
    final validPadas = RashiNakshatraMapping.getPadasForNakshatra(
      selectedRashi,
      selectedNakshatra,
    );
    selectedPada = validPadas.isNotEmpty ? validPadas.first : 1;

    _setupMeterAnimation();
    _updateFavorability();
  }

  void _setupMeterAnimation() {
    _meterAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _meterAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _meterAnimationController,
        curve: Curves.easeOutCubic,
      ),
    );

    _meterAnimationController.forward();
  }

  void _updateFavorability() {
    try {
      // Validate input
      final validation = ValidationUtils.validateInput(
        rashi: selectedRashi,
        nakshatra: selectedNakshatra,
        pada: selectedPada,
      );

      if (validation['valid'] != true) {
        setState(() {
          errorMessage = ValidationUtils.getErrorMessage(
            List<String>.from(validation['errors'] as List),
          );
        });
        return;
      }

      setState(() {
        errorMessage = null;
      });

      scoreBreakdown = FavorabilityController.getScoreBreakdown(
        rashi: selectedRashi,
        nakshatra: selectedNakshatra,
        pada: selectedPada,
        includePada: includePada,
      );

      favorabilityScore = FavorabilityController.calculateFavorability(
        rashi: selectedRashi,
        nakshatra: selectedNakshatra,
        pada: selectedPada,
        includePada: includePada,
      );

      status = FavorabilityController.getStatus(favorabilityScore);

      _meterAnimationController.reset();
      _meterAnimationController.forward();
    } catch (e) {
      setState(() {
        errorMessage = 'Error calculating favorability: $e';
      });
    }
  }

  void _onRashiChanged(String? newValue) {
    if (newValue != null && newValue != selectedRashi) {
      setState(() {
        selectedRashi = newValue;

        // Reset Nakshatra to first valid one for new Rashi
        final validNakshatras = RashiNakshatraMapping.getNakshatrasForRashi(
          selectedRashi,
        );
        selectedNakshatra = validNakshatras.isNotEmpty
            ? validNakshatras.first
            : '';

        // Reset Pada to first valid one for new Nakshatra
        final validPadas = RashiNakshatraMapping.getPadasForNakshatra(
          selectedRashi,
          selectedNakshatra,
        );
        selectedPada = validPadas.isNotEmpty ? validPadas.first : 1;
      });
      _updateFavorability();
    }
  }

  void _onNakshatraChanged(String? newValue) {
    if (newValue != null && newValue != selectedNakshatra) {
      setState(() {
        selectedNakshatra = newValue;

        // Reset Pada to first valid one for new Nakshatra
        final validPadas = RashiNakshatraMapping.getPadasForNakshatra(
          selectedRashi,
          selectedNakshatra,
        );
        selectedPada = validPadas.isNotEmpty ? validPadas.first : 1;
      });
      _updateFavorability();
    }
  }

  void _onPadaChanged(int? newValue) {
    if (newValue != null && newValue != selectedPada) {
      setState(() {
        selectedPada = newValue;
      });
      _updateFavorability();
    }
  }

  void _togglePada(bool newValue) {
    setState(() {
      includePada = newValue;
    });
    _updateFavorability();
  }

  Color _getMeterColor() {
    switch (status) {
      case FavorabilityStatus.favorable:
        return Colors.green;
      case FavorabilityStatus.neutral:
        return Colors.amber;
      case FavorabilityStatus.unfavorable:
        return Colors.red;
    }
  }

  void _toggleTheme() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    widget.onThemeChanged?.call(isDarkMode ? ThemeMode.light : ThemeMode.dark);
  }

  @override
  void dispose() {
    _meterAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FavMeter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: Icon(
                Theme.of(context).brightness == Brightness.dark
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
              onPressed: _toggleTheme,
              tooltip: 'Toggle theme',
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              },
              tooltip: 'About FavMeter',
            ),
          ),
        ],
      ),
      body: ResponsiveLayout.buildResponsiveLayout(
        context: context,
        child: Column(
          children: [
            // Error message if any
            if (errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: _buildErrorCard(errorMessage!),
              ),

            // Input sections - Hierarchical selection flow
            // Step 1: Rashi Selection (always enabled)
            _buildDropdownSection(
              label: 'Step 1: Select Your Rashi',
              value: selectedRashi,
              items: RashiNakshatraMapping.allRashis,
              onChanged: _onRashiChanged,
              enabled: true,
              isRashi: true,
            ),
            const SizedBox(height: 20),

            // Step 2: Nakshatra Selection (enabled only after Rashi is selected)
            _buildDropdownSection(
              label: 'Step 2: Select Your Nakshatra',
              value: selectedNakshatra,
              items: RashiNakshatraMapping.getNakshatrasForRashi(selectedRashi),
              onChanged: _onNakshatraChanged,
              enabled: selectedRashi.isNotEmpty,
              isNakshatra: true,
            ),
            const SizedBox(height: 24),

            // Pada Section (optional)
            _buildPadaSection(),
            const SizedBox(height: 40),

            // Animated Circular Favorability Meter
            AnimatedBuilder(
              animation: _meterAnimation,
              builder: (context, child) {
                return _buildCircularMeter(_meterAnimation.value);
              },
            ),
            const SizedBox(height: 40),

            // Status Message
            Text(
              status.label,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: _getMeterColor(),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              status.message,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey[400]
                    : Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            // Score Breakdown Cards
            _buildScoreBreakdownCards(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorCard(String error) {
    return Card(
      color: Colors.red.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red.shade700),
            const SizedBox(width: 12),
            Expanded(
              child: Text(error, style: TextStyle(color: Colors.red.shade700)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownSection({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    bool enabled = true,
    bool isRashi = false,
    bool isNakshatra = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: enabled ? null : Colors.grey[500],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: enabled
                ? (Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey.shade800
                      : Colors.grey.shade100)
                : (Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey.shade900
                      : Colors.grey.shade200),
            border: Border.all(
              color: enabled
                  ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.3)
                  : Colors.grey.shade400,
            ),
          ),
          child: enabled
              ? DropdownButton<String>(
                  value: value,
                  isExpanded: true,
                  underline: const SizedBox.shrink(),
                  onChanged: onChanged,
                  items: items
                      .map(
                        (item) => DropdownMenuItem(
                          value: item,
                          child: Text(
                            isRashi
                                ? DisplayNames.getRashiDisplayName(item)
                                : isNakshatra
                                ? DisplayNames.getNakshatraDisplayName(item)
                                : item,
                          ),
                        ),
                      )
                      .toList(),
                )
              : Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Select ${label.toLowerCase()} first',
                        style: TextStyle(color: Colors.grey[500]),
                      ),
                    ),
                    Icon(Icons.arrow_drop_down, color: Colors.grey[500]),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildPadaSection() {
    // Get valid Padas for current Nakshatra selection
    final validPadas = RashiNakshatraMapping.getPadasForNakshatra(
      selectedRashi,
      selectedNakshatra,
    );

    // Ensure selected Pada is valid
    if (!validPadas.contains(selectedPada) && validPadas.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          selectedPada = validPadas.first;
        });
      });
    }

    final isNakshatraSelected = selectedNakshatra.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey.shade800
            : Colors.grey.shade50,
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Step 3: Pada (Optional)',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isNakshatraSelected ? null : Colors.grey[500],
                ),
              ),
              Switch(
                value: isNakshatraSelected ? includePada : false,
                onChanged: isNakshatraSelected ? _togglePada : null,
              ),
            ],
          ),
          if (!isNakshatraSelected)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Select a Nakshatra first',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.grey[500]),
              ),
            ),
          if (includePada && isNakshatraSelected) ...[
            const SizedBox(height: 12),
            Text(
              'Select Pada (Valid: ${validPadas.join(", ")})',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(4, (index) {
                final padaNum = index + 1;
                final isValid = validPadas.contains(padaNum);

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ElevatedButton(
                      onPressed: isValid ? () => _onPadaChanged(padaNum) : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: !isValid
                            ? Colors.grey[300]
                            : (selectedPada == padaNum
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context).colorScheme.primary
                                        .withValues(alpha: 0.2)),
                        foregroundColor: !isValid
                            ? Colors.grey[500]
                            : (selectedPada == padaNum
                                  ? Colors.white
                                  : Theme.of(context).brightness ==
                                        Brightness.dark
                                  ? Colors.white
                                  : Colors.black),
                      ),
                      child: Text(
                        'P$padaNum',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCircularMeter(double animationProgress) {
    final meterSize = ResponsiveLayout.getMeterSize(context);
    return CustomPaint(
      size: Size(meterSize, meterSize),
      painter: CircularMeterPainter(
        score: (favorabilityScore * animationProgress).toInt(),
        meterColor: _getMeterColor(),
      ),
      child: SizedBox(
        width: meterSize,
        height: meterSize,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style:
                    Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _getMeterColor(),
                    ) ??
                    const TextStyle(),
                child: Text(
                  '${(favorabilityScore * animationProgress).toInt()}',
                ),
              ),
              Text(
                'out of 100',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[500]
                      : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreBreakdownCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Score Components',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _buildComponentCard(
          title: 'Tara Bala',
          subtitle: 'Star Strength',
          score: scoreBreakdown['taraBala'] as int,
          icon: Icons.star,
          iconColor: Colors.yellow[700],
          componentKey: 'taraBala',
        ),
        _buildComponentCard(
          title: 'Chandra Bala',
          subtitle: 'Moon Strength',
          score: scoreBreakdown['chandraBala'] as int,
          icon: Icons.nightlight_round,
          iconColor: Colors.blue,
          componentKey: 'chandraBala',
        ),
        _buildComponentCard(
          title: 'Pada Bala',
          subtitle: 'Quarter Strength',
          score: scoreBreakdown['padaBala'] as int,
          icon: Icons.filter_4,
          iconColor: Colors.purple,
          componentKey: 'padaBala',
        ),
        _buildComponentCard(
          title: 'Abhijit Muhurta',
          subtitle: 'Auspicious Timing',
          score: scoreBreakdown['abhijitMuhurta'] as int,
          icon: Icons.access_time,
          iconColor: Colors.green,
          componentKey: 'abhijitMuhurta',
        ),
        _buildComponentCard(
          title: 'Rahu Kalam',
          subtitle: 'Shadow Period',
          score: 100 - (scoreBreakdown['rahuKalam'] as int),
          icon: Icons.do_not_disturb,
          iconColor: Colors.orange,
          isNegative: true,
          componentKey: 'rahuKalam',
        ),
        _buildComponentCard(
          title: 'Yamagandam',
          subtitle: 'Death Lord Period',
          score: 100 - (scoreBreakdown['yamagandam'] as int),
          icon: Icons.warning,
          iconColor: Colors.red,
          isNegative: true,
          componentKey: 'yamagandam',
        ),
        _buildComponentCard(
          title: 'Gulika Kalam',
          subtitle: 'Shadow Planet Period',
          score: 100 - (scoreBreakdown['gulikaKalam'] as int),
          icon: Icons.cloud_queue,
          iconColor: Colors.indigo,
          isNegative: true,
          componentKey: 'gulikaKalam',
        ),
      ],
    );
  }

  Widget _buildComponentCard({
    required String title,
    required String subtitle,
    required int score,
    required IconData icon,
    required Color? iconColor,
    bool isNegative = false,
    String componentKey = '',
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey[400]
                          : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getScoreColor(score),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$score',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  if (componentKey.isNotEmpty)
                    SizedBox(
                      width: 32,
                      height: 32,
                      child: IconButton(
                        icon: Icon(
                          Icons.info_outline,
                          size: 20,
                          color: Colors.grey[600],
                        ),
                        onPressed: () =>
                            _showComponentExplanation(componentKey),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showComponentExplanation(String componentKey) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.grey.shade900
          : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: DraggableScrollableSheet(
          expand: false,
          builder: (context, scrollController) => SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        ScoreExplanation.getTitle(componentKey),
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  ScoreExplanation.getExplanation(componentKey),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.6,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey[300]
                        : Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getScoreColor(int score) {
    if (score >= 75) return Colors.green;
    if (score >= 50) return Colors.amber;
    return Colors.red;
  }
}

class CircularMeterPainter extends CustomPainter {
  final int score;
  final Color meterColor;

  const CircularMeterPainter({required this.score, required this.meterColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Background circle (gray)
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.grey[300]!
        ..style = PaintingStyle.stroke
        ..strokeWidth = 16,
    );

    // Foreground arc (colored based on favorability)
    final sweepAngle = (360 * score / 100) * (3.14159 / 180);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.14159 / 2, // Start from top
      sweepAngle,
      false,
      Paint()
        ..color = meterColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 16
        ..strokeCap = StrokeCap.round,
    );

    // Center circle for visual appeal
    canvas.drawCircle(
      center,
      radius * 0.4,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(CircularMeterPainter oldDelegate) {
    return oldDelegate.score != score || oldDelegate.meterColor != meterColor;
  }
}
