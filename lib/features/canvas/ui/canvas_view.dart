import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mutter/core/services/sync_engine.dart';
import 'package:mutter/features/canvas/painters/active_painter.dart';
import 'package:mutter/features/canvas/painters/canvas_painter.dart';
import 'package:mutter/features/canvas/painters/shader_painter.dart';
import 'package:mutter/features/canvas/ui/input_handler.dart';
import 'package:provider/provider.dart';

class CanvasView extends StatelessWidget {
  const CanvasView({super.key});

  @override
  Widget build(BuildContext context) {
    return InputHandler(
      child: Container(
        // TODO set canvas size from settings
        width: 1000,
        height: 1000,
        color:
            Colors.grey[100], // Add background color to see the canvas bounds
        child: Stack(
          children: [
            ...context.watch<SyncEngine>().layers.map((layer) {
              return CustomPaint(
                painter: CanvasPainter(layer),
                size: const Size(1000, 1000), // Explicit size
              );
            }),
            ...context.watch<SyncEngine>().activeLayers.entries.map((entry) {
              return CustomPaint(
                painter: ActivePainter(entry.value),
                size: const Size(1000, 1000), // Explicit size
              );
            }),
          ],
        ),
      ),
    );
  }
}
