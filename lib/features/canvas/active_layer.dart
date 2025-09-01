import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/brush.dart';
import 'package:mutter/core/models/layer.dart';
import 'package:mutter/core/models/user.dart';
import 'package:mutter/features/canvas/elements/stroke.dart';
import 'package:uuid/uuid.dart';

/// Mainly used for drawing to prevent constant redrawing of the entire layer
class ActiveLayer extends Layer {
  User author;
  BrushStroke? stroke;
  Brush? brush;

  ActiveLayer({required super.id, required this.author});

  void startNewStroke(Offset point, Brush brush) {
    stroke = BrushStroke(id: Uuid().v4(), author: author, brush: brush);
    this.brush = brush;
    stroke!.addPoint(point); // Add the first point immediately
    notifyListeners();
  }

  // For Drawing
  void addPoint(Offset point) {
    if (stroke != null) {
      stroke!.addPoint(point);
      notifyListeners();
    }
  }

  void commit(Layer layer) {
    if (stroke == null) return;
    layer.addElement(stroke!);
  }

  @override
  void render(Canvas canvas) {
    if (stroke == null) {
      return; // Don't print debug message for normal state
    }

    stroke!.draw(canvas);
  }
}
