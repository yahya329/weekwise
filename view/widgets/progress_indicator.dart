import 'package:flutter/material.dart';

// progress bar makhsoos lel mawad
class AcademicProgressIndicator extends StatelessWidget {
  final double progress; // mn 0.0 le 1.0
  final double height;

  const AcademicProgressIndicator({
    super.key,
    required this.progress,
    this.height = 10,
  });

  // benghayar el lawn 3ala 7asab el nesba
  Color _resolveColor(double value) {
    if (value >= 0.80) return Colors.green.shade600;
    if (value >= 0.60) return Colors.orange.shade600;
    return Colors.red.shade600;
  }

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    final percentageText = '${(clamped * 100).toStringAsFixed(0)}%';
    final barColor = _resolveColor(clamped);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          percentageText,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
            color: barColor,
          ),
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: LinearProgressIndicator(
            value: clamped,
            minHeight: height,
            backgroundColor: barColor.withOpacity(0.15),
            valueColor: AlwaysStoppedAnimation<Color>(barColor),
          ),
        ),
      ],
    );
  }
}