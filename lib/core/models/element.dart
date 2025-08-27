import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/user.dart';

class Element {
  final String id;
  final User author;
  Rect? _computedBounds;

  Element({required this.id, required this.author});

  void getBounds() {}
  void _computeBounds() {}
  void draw(Canvas canvas) {}
  void hitTest(Offset position) {}
}
