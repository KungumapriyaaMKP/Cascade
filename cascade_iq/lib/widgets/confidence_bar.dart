import 'package:flutter/material.dart';

class ConfidenceBar extends StatelessWidget {
  final double confidence; // 0.0 to 1.0
  const ConfidenceBar({super.key, required this.confidence});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Recommendation Confidence",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            Text(
              "${(confidence * 100).toInt()}%",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: _getColor(confidence),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: confidence,
            minHeight: 8,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(_getColor(confidence)),
          ),
        ),
      ],
    );
  }

  Color _getColor(double value) {
    if (value > 0.8) return Colors.green;
    if (value > 0.5) return Colors.orange;
    return Colors.red;
  }
}
