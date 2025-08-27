import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/element.dart' as mutter;

class Layer extends ChangeNotifier {
  final String id;
  String? name;

  List<mutter.Element> elements = [];

  Layer({required this.id});

  void addElement(mutter.Element element) {
    elements.add(element);
    notifyListeners();
  }

  void removeElement(String id) {
    elements.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void clear() {
    elements.clear();
    notifyListeners();
  }

  void render(Canvas canvas) {
    for (var element in elements) {
      element.draw(canvas);
    }
  }
}
