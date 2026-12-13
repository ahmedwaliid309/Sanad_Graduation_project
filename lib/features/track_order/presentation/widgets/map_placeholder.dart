import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/widgets/back_circle_button.dart';

/// Static map mock (drawn once with a CustomPainter — very cheap).
/// TODO: replace with a real map (google_maps_flutter / flutter_map).
class MapPlaceholder extends StatelessWidget {
  const MapPlaceholder({super.key, required this.topInset});

  /// Status-bar height, so the map can extend under it like the design.
  final double topInset;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210 + topInset,
      child: Stack(
        children: [
          const Positioned.fill(
            child: RepaintBoundary(child: CustomPaint(painter: _MapPainter())),
          ),
          const Align(
            alignment: Alignment(-0.03, 0.05),
            child: Icon(Icons.location_on, size: 34, color: AppColors.primary),
          ),
          const Align(
            alignment: Alignment(0.44, -0.5),
            child: Icon(Icons.location_on, size: 34, color: AppColors.accent),
          ),
          PositionedDirectional(
            start: 20, // right side in RTL
            top: topInset + 12,
            child: const BackCircleButton(),
          ),
        ],
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  const _MapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.tint);

    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 9;

    for (final fx in const [0.37, 0.73]) {
      final x = size.width * fx;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), road);
    }
    for (final fy in const [0.31, 0.71]) {
      final y = size.height * fy;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), road);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
