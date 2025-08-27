import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/layer.dart';

class CanvasPainter extends CustomPainter {
  Layer layer;
  CanvasPainter(this.layer);
  @override
  void paint(Canvas canvas, Size size) {
    // Paint the layer on the canvas
    layer.render(canvas);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate != this;
  }
}
