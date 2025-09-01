// The brush calculates the data to be added to the stroke

import 'dart:ui' as ui;

import 'package:flutter/services.dart';

class Brush {
  final double size;
  final ui.Color color;
  final double opacity;
  final double flow;
  final double hardness;
  final String texturePath;
  bool _textureLoading = false;
  ui.Image? texture;

  Brush({
    this.size = 5.0,
    this.color = const ui.Color(0xFF000000),
    this.opacity = 1.0,
    this.flow = 1.0,
    this.hardness = 1.0,
    this.texturePath = 'assets/brushes/sample.png',
    this.texture,
  });

  Future<void> loadTexture() async {
    if (texture != null || _textureLoading) return;
    _textureLoading = true;
    final ByteData data = await rootBundle.load(texturePath);
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    texture = frame.image;
    _textureLoading = false;
    print('Brush texture loaded from $texturePath');
  }
}
