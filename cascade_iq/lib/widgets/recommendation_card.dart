import 'package:flutter/material.dart';
import '../models/recommendation_model.dart';

class RecommendationCard extends StatelessWidget {
  final Recommendation recommendation;
  final VoidCallback onTap;
  final bool isOptionA;

  const RecommendationCard({
    super.key,
    required this.recommendation,
    required this.onTap,
    this.isOptionA = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isOptionA ? Colors.indigo.shade50 : Colors.deepOrange.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isOptionA ? Colors.indigo.shade100 : Colors.deepOrange.shade100,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  recommendation.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isOptionA ? Colors.indigo.shade900 : Colors.deepOrange.shade900,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.green),
                  ),
                  child: Text(
                    recommendation.savings,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              recommendation.description,
              style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
            ),
            if (recommendation.extraInfo != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    isOptionA ? Icons.timer_outlined : Icons.route_outlined,
                    size: 16,
                    color: Colors.grey.shade600,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    recommendation.extraInfo!,
                    style: TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
