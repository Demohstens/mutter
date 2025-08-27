import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/element.dart' as prefix;
import 'package:mutter/core/models/layer.dart';

class BrushStroke extends prefix.Element {
  List<Offset> _points = [];

  BrushStroke({required super.id, required super.author});

  void addPoint(Offset point) {
    _points.add(point);
  }

  void clear() {
    _points.clear();
  }

  @override
  void draw(Canvas canvas) {
    // TODO draw the stroke using the brush
    final paint = Paint()
      ..color = Colors.black
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.0;

    // construct the path from points
    final path = Path();
    if (_points.isNotEmpty) {
      path.moveTo(_points.first.dx, _points.first.dy);
      for (int i = 1; i < _points.length; i++) {
        path.lineTo(_points[i].dx, _points[i].dy);
      }
    }

    canvas.drawPath(path, paint);
  }
}
