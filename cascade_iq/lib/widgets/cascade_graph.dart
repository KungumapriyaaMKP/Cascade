import 'package:flutter/material.dart';

class CascadeGraph extends StatelessWidget {
  const CascadeGraph({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: CustomPaint(
        painter: GraphPainter(),
      ),
    );
  }
}

class GraphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.red.shade400
      ..strokeWidth = 2
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 2;

    // Displacement and spacing
    double centerX = size.width / 2;
    double centerY = size.height / 2;

    // Center Node (Disruption)
    Offset disruption = Offset(centerX, 30);
    _drawNode(canvas, disruption, "DISRUPTION", Colors.red.shade800, paint);

    // Impacted Nodes
    Offset truck1 = Offset(centerX - 80, 100);
    Offset truck2 = Offset(centerX, 100);
    Offset truck3 = Offset(centerX + 80, 100);

    Offset warehouse = Offset(centerX - 40, 160);
    Offset rail = Offset(centerX + 40, 160);

    // Draw lines
    canvas.drawLine(disruption, truck1, linePaint);
    canvas.drawLine(disruption, truck2, linePaint);
    canvas.drawLine(disruption, truck3, linePaint);

    canvas.drawLine(truck1, warehouse, linePaint);
    canvas.drawLine(truck2, warehouse, linePaint);
    canvas.drawLine(truck3, rail, linePaint);

    // Draw nodes
    _drawNode(canvas, truck1, "MH-04", Colors.orange.shade700, paint);
    _drawNode(canvas, truck2, "MH-43", Colors.orange.shade700, paint);
    _drawNode(canvas, truck3, "GA-02", Colors.orange.shade700, paint);
    _drawNode(canvas, warehouse, "WH-A4", Colors.blue.shade700, paint);
    _drawNode(canvas, rail, "RAKE-12", Colors.green.shade700, paint);
  }

  void _drawNode(Canvas canvas, Offset offset, String label, Color color, Paint paint) {
    paint.color = color;
    canvas.drawCircle(offset, 12, paint);
    
    TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    )..layout()..paint(canvas, Offset(offset.dx - 15, offset.dy + 15));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
