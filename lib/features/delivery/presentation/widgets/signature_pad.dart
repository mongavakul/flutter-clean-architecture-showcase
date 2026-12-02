import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/features/delivery/domain/entities/proof_of_delivery.dart';
import 'package:material_ui/material_ui.dart';

/// Interactive signature capture canvas supporting mouse and touch drawing.
class SignaturePad extends StatefulWidget {
  const SignaturePad({
    required this.strokes,
    required this.onChanged,
    super.key,
    this.height = 170,
  });

  final List<List<SignaturePoint>> strokes;
  final ValueChanged<List<List<SignaturePoint>>> onChanged;
  final double height;

  @override
  State<SignaturePad> createState() => _SignaturePadState();
}

class _SignaturePadState extends State<SignaturePad> {
  List<SignaturePoint> _currentStroke = [];

  void _startStroke(Offset localPosition, Size size) {
    final clamped = _clamp(localPosition, size);
    setState(() {
      _currentStroke = [SignaturePoint(x: clamped.dx, y: clamped.dy)];
    });
  }

  void _updateStroke(Offset localPosition, Size size) {
    final clamped = _clamp(localPosition, size);
    setState(() {
      _currentStroke = [
        ..._currentStroke,
        SignaturePoint(x: clamped.dx, y: clamped.dy),
      ];
    });
  }

  void _endStroke() {
    if (_currentStroke.isEmpty) return;
    final updated = [...widget.strokes, _currentStroke];
    setState(() {
      _currentStroke = [];
    });
    widget.onChanged(updated);
  }

  Offset _clamp(Offset offset, Size size) {
    return Offset(
      offset.dx.clamp(0.0, size.width),
      offset.dy.clamp(0.0, size.height),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasAnyStrokes =
        widget.strokes.any((s) => s.isNotEmpty) || _currentStroke.isNotEmpty;

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, widget.height);
        return Container(
          height: widget.height,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border, width: 1.4),
          ),
          clipBehavior: Clip.antiAlias,
          child: GestureDetector(
            key: const Key('signature_pad_canvas'),
            onPanStart: (details) => _startStroke(details.localPosition, size),
            onPanUpdate: (details) =>
                _updateStroke(details.localPosition, size),
            onPanEnd: (_) => _endStroke(),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (!hasAnyStrokes)
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.draw_outlined,
                          color: AppColors.textMuted,
                          size: 26,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Sign inside this box',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ),
                CustomPaint(
                  painter: _SignaturePainter(
                    strokes: widget.strokes,
                    activeStroke: _currentStroke,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SignaturePainter extends CustomPainter {
  _SignaturePainter({required this.strokes, required this.activeStroke});

  final List<List<SignaturePoint>> strokes;
  final List<SignaturePoint> activeStroke;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.navy
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in [...strokes, activeStroke]) {
      if (stroke.isEmpty) continue;
      if (stroke.length == 1) {
        canvas.drawCircle(
          Offset(stroke.first.x, stroke.first.y),
          1.5,
          paint..style = PaintingStyle.fill,
        );
        paint.style = PaintingStyle.stroke;
        continue;
      }

      final path = Path()..moveTo(stroke.first.x, stroke.first.y);
      for (var i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].x, stroke[i].y);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SignaturePainter oldDelegate) {
    return oldDelegate.strokes != strokes ||
        oldDelegate.activeStroke != activeStroke;
  }
}
