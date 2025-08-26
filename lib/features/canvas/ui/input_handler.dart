import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
  final ValueNotifier<Matrix4> _transformNotifier = ValueNotifier(
    Matrix4.identity(),
  );
  Offset _panOffset = Offset.zero;
  double _scale = 1.0;

  void _handlePointerSignal(PointerSignalEvent event) {
    if (widget.enableScroll && event is PointerScrollEvent) {
      // Subtract the scroll delta to invert the zoom direction
      final double zoomDelta = -event.scrollDelta.dy / 1000.0;
      final double newScale = (_scale + zoomDelta).clamp(0.1, 10.0);

      if (newScale != _scale) {
        _scale = newScale;
        _updateTransform();
      }
    }
  }

  // Handles panning gestures
  void _handlePanUpdate(DragUpdateDetails details) {
    _panOffset += details.delta;
    _updateTransform();
  }

  void _updateTransform() {
    final panMatrix = Matrix4.translationValues(
      _panOffset.dx,
      _panOffset.dy,
      0.0,
    );
    final scaleMatrix = Matrix4.diagonal3Values(_scale, _scale, 1.0);
    _transformNotifier.value = panMatrix * scaleMatrix;
  }

  @override
  Widget build(BuildContext context) {
    var syncEngineRef = context.read<SyncEngine>();
    var contextSwitchRef = context.read<ContextSwitch>();

    CanvasController controller = CanvasController(
      syncEngineRef,
      contextSwitchRef,
    );
    return SizedBox.expand(
      child: Listener(
        behavior: HitTestBehavior.opaque,
        // Register all event callbacks to the controller
        onPointerDown: (event) => controller.handlePointerDown(event),
        onPointerMove: (event) => controller.handlePointerMove(event),
        onPointerUp: (event) => controller.handlePointerUp(event),
        onPointerCancel: (event) => controller.handlePointerCancel(event),
        onPointerHover: (event) => controller.handlePointerHover(event),
        onPointerSignal: _handlePointerSignal,
        child: ValueListenableBuilder<Matrix4>(
          valueListenable: _transformNotifier,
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
