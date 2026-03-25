import 'package:flutter/material.dart';

/// Reusable disclaimer widget for displaying legal/informational notices
class DisclaimerWidget extends StatefulWidget {
  final bool initiallyExpanded;
  final String? title;

  const DisclaimerWidget({
    super.key,
    this.initiallyExpanded = false,
    this.title,
  });

  @override
  State<DisclaimerWidget> createState() => _DisclaimerWidgetState();
}

class _DisclaimerWidgetState extends State<DisclaimerWidget> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    const disclaimerText = '''Disclaimer:
This application is intended to provide general, high-level
astrological information for educational and entertainment purposes only.
It should not be considered professional advice.
Users who rely on astrology or horoscope-based guidance
are encouraged to consult qualified astrology professionals
for personalized and authoritative insights.''';

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Theme.of(context).brightness == Brightness.dark
          ? Colors.grey.shade900
          : Colors.grey.shade50,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              child: Row(
                children: [
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: Colors.grey[500],
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.title ?? 'Disclaimer',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  Icon(Icons.info_outline, color: Colors.grey[400], size: 16),
                ],
              ),
            ),
            if (_isExpanded) ...[
              const SizedBox(height: 12),
              Divider(color: Colors.grey[300], height: 1),
              const SizedBox(height: 12),
              Text(
                disclaimerText,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[400]
                      : Colors.grey[700],
                  height: 1.5,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
