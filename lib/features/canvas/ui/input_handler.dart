import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:mutter/core/services/settings.dart';
import 'package:mutter/core/services/sync_engine.dart';
import 'package:mutter/features/canvas/canvas_controller.dart';
import 'package:mutter/features/canvas/context_switch.dart';
import 'package:provider/provider.dart';

class InputHandler extends StatefulWidget {
  final Widget? child;
  final bool enableScroll;
  final double maxScale;
  final double minScale;
  const InputHandler({
    super.key,
    this.child,
    this.enableScroll = true,
    this.maxScale = 10,
    this.minScale = 0.1,
  });

  @override
  State<InputHandler> createState() => _InputHandlerState();
}

class _InputHandlerState extends State<InputHandler> {
  final TransformationController _transformationController =
      TransformationController();
  late CanvasController _controller;
  bool _controllerInitialized = false;

  @override
  void initState() {
    super.initState();
    // We'll initialize the controller in didChangeDependencies to access context
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Initialize controller only once with context dependencies
    if (!_controllerInitialized) {
      var syncEngineRef = context.read<SyncEngine>();
      var contextSwitchRef = context.read<ContextSwitch>();
      var settingsRef = context.read<Settings>();

      _controller = CanvasController(
        syncEngineRef,
        contextSwitchRef,
        settingsRef,
        _transformationController,
      );
      _controllerInitialized = true;
    }
  }

  void _handlePointerSignal(PointerSignalEvent event) {
    // TODO: Implement zooming
    if (widget.enableScroll && event is PointerScrollEvent) {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Listener(
        behavior: HitTestBehavior.opaque,
        // Register all event callbacks to the controller
        onPointerDown: (event) => _controller.handlePointerDown(event),
        onPointerMove: (event) => _controller.handlePointerMove(event),
        onPointerUp: (event) => _controller.handlePointerUp(event),
        onPointerCancel: (event) => _controller.handlePointerCancel(event),
        onPointerHover: (event) => _controller.handlePointerHover(event),
        onPointerSignal: _handlePointerSignal,
        child: ValueListenableBuilder<Matrix4>(
          valueListenable: _transformationController,
          builder: (context, transform, child) {
            return Transform(
              alignment: Alignment.center,
              transform: transform,
              child: widget.child,
            );
          },
        ),
      ),
    );
  }
}
