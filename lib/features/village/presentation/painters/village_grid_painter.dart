import 'package:material_ui/material_ui.dart';

class VillageGridPainter extends CustomPainter {
  const VillageGridPainter({required this.gridSize, required this.isNight});

  final int gridSize;
  final bool isNight;

  @override
  void paint(Canvas canvas, Size size) {
    final cellWidth = size.width / gridSize;
    final cellHeight = size.height / gridSize;

    final tilePaint = Paint();

    final borderPaint = Paint()
      ..color = isNight ? const Color(0xFF344C68) : const Color(0xFFB4C7D5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.6;

    for (int y = 0; y < gridSize; y++) {
      for (int x = 0; x < gridSize; x++) {
        final rect = Rect.fromLTWH(
          x * cellWidth,
          y * cellHeight,
          cellWidth,
          cellHeight,
        );

        final isEven = (x + y).isEven;

        tilePaint.color = isNight
            ? isEven
                  ? const Color(0xFF405A76)
                  : const Color(0xFF496681)
            : isEven
            ? const Color(0xFFE7F0F6)
            : const Color(0xFFDCE8F0);

        canvas.drawRect(rect, tilePaint);
        canvas.drawRect(rect, borderPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant VillageGridPainter oldDelegate) {
    return oldDelegate.gridSize != gridSize || oldDelegate.isNight != isNight;
  }
}
