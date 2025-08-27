import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/layer.dart';
import 'package:mutter/features/canvas/active_layer.dart';

class ActivePainter extends CustomPainter {
  final ActiveLayer layer;

  ActivePainter(this.layer) : super(repaint: layer);

  @override
  void paint(Canvas canvas, Size size) {
    // Paint the layer on the canvas
    layer.render(canvas);
  }

  @override
  bool shouldRepaint(covariant ActivePainter oldDelegate) {
    return oldDelegate.layer != layer;
  }
}
