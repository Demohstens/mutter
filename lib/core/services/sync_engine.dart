import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/user.dart';

class SyncEngine extends ChangeNotifier {
  List<User> users = [];

  SyncEngine();
}
