import 'dart:ui';

import 'package:mutter/core/models/brush.dart';
import 'package:mutter/core/models/tool.dart';

// TODO load brushes from files
class BrushTool extends Tool {
  Brush selectedBrush;

  BrushTool({Brush? selectedBrush})
    : selectedBrush =
          selectedBrush ?? Brush(color: Color(0xFF000000), size: 5.0),
      super(name: 'Brush');
}
