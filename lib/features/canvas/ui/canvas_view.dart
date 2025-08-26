import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mutter/core/services/sync_engine.dart';
import 'package:mutter/features/canvas/canvas_controller.dart';
import 'package:mutter/features/canvas/context_switch.dart';
import 'package:mutter/features/canvas/ui/input_handler.dart';
import 'package:provider/provider.dart';

class CanvasView extends StatelessWidget {
  const CanvasView({super.key});

  @override
  Widget build(BuildContext context) {
    return InputHandler(
      child: Listener(
        child: Container(
          width: 1000,
          height: 1000,
          color: Colors.black,
          child: Text(""),
        ),
      ),
    );
  }
}
