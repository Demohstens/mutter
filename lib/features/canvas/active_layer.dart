import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/layer.dart';
import 'package:mutter/core/models/user.dart';
import 'package:mutter/features/canvas/elements/stroke.dart';
import 'package:uuid/uuid.dart';

/// Mainly used for drawing to prevent constant redrawing of the entire layer
class ActiveLayer extends Layer {
  User author;
  BrushStroke stroke;

  ActiveLayer({required super.id, required this.author})
    : stroke = BrushStroke(id: Uuid().v4(), author: author);

  // For Drawing
  void addPoint(Offset point) {
    stroke.addPoint(point);
    notifyListeners();
  }

  void commmit(Layer layer) {
    layer.addElement(stroke);
    stroke = BrushStroke(id: Uuid().v4(), author: author);
  }

  @override
  void render(Canvas canvas) {
    stroke.draw(canvas);
  }
}
