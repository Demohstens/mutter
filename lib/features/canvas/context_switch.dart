import 'package:flutter/widgets.dart';

class ContextSwitch extends ChangeNotifier {
  Context ctx = Context.unknown;

  ContextSwitch() {}

  void switchContext(Context newContext) {
    ctx = newContext;
    notifyListeners();
  }
}

enum Context { drawing, writing, panning, unknown }
