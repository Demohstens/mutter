import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/layer.dart';
import 'package:mutter/core/models/user.dart';
import 'package:mutter/features/canvas/active_layer.dart';
import 'package:mutter/features/canvas/tools/brush_tool.dart';

/// The syncengine handes the state of the document and synchronizes it between multiple users
/// Responsibilities:
/// - handles the local document state
/// - applies incoming events to the local document state
/// - dispatches local events to other users
/// - manages the list of connected users
/// - manages the list of layers in the document
/// - manages the active layer
///
/// It DOES NOT:
/// - handle API requests and networking, that is done by a separate service
class SyncEngine extends ChangeNotifier {
  // List of connected users
  List<User> connectedUsers = [];

  // Owner of the current document
  User? owner;

  // List of layers in the current document.
  List<Layer> layers = [Layer(id: '0')];

  // The Layer used for storing temporary strokes before they are //
  // committed to a permanent layer.
  // Mapped by user ID
  Map<String, ActiveLayer> activeLayers = {};

  SyncEngine();

  void connectUser(User user) {
    connectedUsers.add(user);
    activeLayers[user.uuid] = ActiveLayer(
      id: 'active_${user.uuid}',
      author: user,
    );
    // Only notify listeners if there is more than one user connected
    // A local user will always be connected, so this prevents
    // Redrawing before the state is initialized
    if (connectedUsers.length > 1) notifyListeners();
  }

  void disconnectUser(User user) {
    connectedUsers.removeWhere((u) => u.uuid == user.uuid);
    activeLayers.remove(user.uuid);
    notifyListeners();
  }

  void beginStroke(Offset position, BrushTool tool, String userId) {
    activeLayers[userId]?.startNewStroke(position, tool.selectedBrush);
  }

  void updateStroke(Offset pos, String userId, BrushTool tool) {
    var userLayer = activeLayers[userId];
    if (userLayer == null) {
      userLayer = ActiveLayer(
        id: 'active_$userId',
        author: connectedUsers.firstWhere((u) => u.uuid == userId),
      );
      activeLayers[userId] = userLayer;
    }
    userLayer.addPoint(pos);
  }

  void endStroke(String userId) {
    activeLayers[userId]?.commit(layers.first);
    activeLayers[userId]?.clear();
  }
}
