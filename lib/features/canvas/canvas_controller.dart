import 'package:flutter/gestures.dart';
import 'package:mutter/core/models/tool.dart';
import 'package:mutter/core/services/sync_engine.dart';
import 'package:mutter/features/canvas/context_switch.dart';
import 'package:mutter/features/canvas/tools/brush.dart';

// The `CanvasController` is responsible for managing local state (whilst drawing) and dispatching as well as recieving events from the SyncEngine
class CanvasController {
  final SyncEngine _syncEngine;
  final ContextSwitch _contextSwitch;

  Tool selectedTool = BrushTool();

  CanvasController(this._syncEngine, this._contextSwitch);
  void addPoint() {}
  void handlePointerDown(PointerDownEvent event) {
    switch (event.kind) {
      case PointerDeviceKind.trackpad:
      case PointerDeviceKind.mouse:
        {
          print("Mouse");
        }
      case PointerDeviceKind.stylus:
      case PointerDeviceKind.invertedStylus:
        {}
      case PointerDeviceKind.touch:
        {}
      case PointerDeviceKind.unknown:
        {}
    }
  }

  void handlePointerMove(PointerMoveEvent event) {}
  void handlePointerUp(PointerUpEvent event) {}
  void handlePointerHover(PointerHoverEvent event) {}
  void handlePointerCancel(PointerCancelEvent event) {}
  // void handlePanStart
}
