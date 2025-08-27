import 'dart:ui';

import 'package:uuid/uuid.dart';

// Local class for a user. Should be gotten from the database/backend but can also be created locally for offline use.
class User {
  final String uuid;
  String? name;
  String? email;
  Image? profilePicture;
  Color? color;

  User({required String name, this.email, this.profilePicture, this.color})
    : uuid = Uuid().v4();
}
