import 'package:flutter/widgets.dart';

abstract class Tool {
  final String name;
  final Image? icon;

  Tool({required this.name, this.icon});
}
