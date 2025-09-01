import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mutter/core/models/brush.dart';
import 'package:mutter/core/models/tool.dart';
import 'package:mutter/core/services/settings.dart';
import 'package:mutter/core/services/sync_engine.dart';
import 'package:mutter/features/canvas/context_switch.dart';
import 'package:mutter/features/canvas/tools/brush_tool.dart';

// The `CanvasController` is responsible for managing local state (whilst drawing) and dispatching as well as recieving events from the SyncEngine
class CanvasController {
  final SyncEngine _syncEngine;
  final ContextSwitch _contextSwitch;
  final Settings _settings;
  final TransformationController _transformationController;

  Tool selectedTool = BrushTool();

  CanvasController(
    this._syncEngine,
    this._contextSwitch,
    this._settings,
    this._transformationController,
  ) {
    // Connect the local user to the sync engine
    _syncEngine.connectUser(_settings.localUser);
  }

  // Helper method to transform screen coordinates to canvas coordinates
  Offset _transformToCanvasCoordinates(Offset screenPosition) {
    try {
      final Matrix4 transform = _transformationController.value;
      final Matrix4 invertedTransform = Matrix4.inverted(transform);
      final transformedPosition = MatrixUtils.transformPoint(
        invertedTransform,
        screenPosition,
      );
      return transformedPosition;
    } catch (e) {
      // If transformation fails, return the original position
      print('Transformation error: $e');
      return screenPosition;
    }
  }

  void addPoint() {}
  void handlePointerDown(PointerDownEvent event) {
    switch (event.kind) {
      case PointerDeviceKind.trackpad:
      case PointerDeviceKind.mouse:
        {
          // Left click
          // Determine if we should draw or pan
          if (event.buttons == kPrimaryMouseButton &&
              selectedTool is BrushTool &&
              _settings.mouseCanDraw) {
            // Draw
            _contextSwitch.switchContext(Context.drawing);

            // Transform the pointer position to the canvas coordinate system
            final transformedPosition = _transformToCanvasCoordinates(
              event.localPosition,
            );

            _syncEngine.beginStroke(
              transformedPosition,
              selectedTool as BrushTool,
              _settings.localUser.uuid,
            );
          } else if (event.buttons == kMiddleMouseButton) {
            // Pan
            _contextSwitch.switchContext(Context.panning);
          }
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

  void handlePointerMove(PointerMoveEvent event) {
    switch (_contextSwitch.ctx) {
      case Context.drawing:
        {
          // Transform the pointer position to the canvas coordinate system
          final transformedPosition = _transformToCanvasCoordinates(
            event.localPosition,
          );
          _syncEngine.updateStroke(
            transformedPosition,
            _settings.localUser.uuid,
            selectedTool as BrushTool,
          );
        }

      case Context.panning:
        {
          // Update the pan offset
          _transformationController.value = Matrix4.translationValues(
            _transformationController.value.row0[3] + event.delta.dx,
            _transformationController.value.row1[3] + event.delta.dy,
            0.0,
          );
        }
      case Context.unknown:
        {}
      case Context.writing:
        {}
    }
  }

  void handlePointerUp(PointerUpEvent event) {
    switch (_contextSwitch.ctx) {
      case Context.drawing:
        {
          _syncEngine.endStroke(_settings.localUser.uuid);
          _contextSwitch.switchContext(Context.unknown);
        }
      case Context.panning:
        {
          _contextSwitch.switchContext(Context.unknown);
        }
      case Context.unknown:
        {}
      case Context.writing:
        {}
    }
  }

  void handlePointerHover(PointerHoverEvent event) {}
  void handlePointerCancel(PointerCancelEvent event) {}
  // void handlePanStart
}
