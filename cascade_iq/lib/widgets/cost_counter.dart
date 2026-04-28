import 'dart:async';
import 'package:flutter/material.dart';

class CostCounter extends StatefulWidget {
  final double initialSavings;
  const CostCounter({super.key, required this.initialSavings});

  @override
  State<CostCounter> createState() => _CostCounterState();
}

class _CostCounterState extends State<CostCounter> {
  late double _currentSavings;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _currentSavings = widget.initialSavings;
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (mounted) {
        setState(() {
          _currentSavings += 15.5; // Simulating accumulating savings or avoided loss
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.trending_up, color: Colors.green.shade700, size: 20),
          const SizedBox(width: 8),
          Text(
            "₹${_currentSavings.toStringAsFixed(2)} saved for MH-04-BT-2291",
            style: TextStyle(
              color: Colors.green.shade900,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
