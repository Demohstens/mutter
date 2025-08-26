import 'package:flutter/widgets.dart';

class Settings extends ChangeNotifier {
  // Whether or not a primary mouse click should enter typing mode
  // At that location
  // If the context is in typing mode, the mouse will always set the cursor.
  bool mouseSetsTypingCursor = true;

  bool mouseCanDraw = true;
  bool touchCanDraw = true;
}
