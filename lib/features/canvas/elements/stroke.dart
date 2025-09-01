import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mutter/core/models/brush.dart';
import 'package:mutter/core/models/element.dart' as prefix;
import 'package:mutter/core/models/layer.dart';
import 'package:open_simplex_2/open_simplex_2.dart';

class BrushStroke extends prefix.Element {
  List<Offset> _points = [];

  ui.Image? _noiseImage;

  final Brush brush;

  BrushStroke({required super.id, required super.author, required this.brush});

  void addPoint(Offset point) {
    _points.add(point);
  }

  void clear() {
    _points.clear();
  }

  // Public getter for points count
  int get pointsCount => _points.length;

  // Public getter for points (read-only)
  List<Offset> get points => List.unmodifiable(_points);

  @override
  void draw(Canvas canvas) {
    if (_points.length < 2) return;

    final shader = getShader();
    if (shader == null) {
      print('USING FALLBACK - Shader not ready');

      return;
    }

    print('USING SHADER - Drawing stroke with shader');
    // --- Build stroke mesh ---
    final List<Offset> vertices = [];
    final List<int> indices = [];
    final List<Offset> texCoords = [];

    // Compute total stroke length
    double totalLength = 0.0;
    for (int i = 0; i < _points.length - 1; i++) {
      totalLength += (_points[i + 1] - _points[i]).distance;
    }

    double currentLength = 0.0;

    for (int i = 0; i < _points.length; i++) {
      final prev = i > 0 ? _points[i - 1] : _points[i];
      final curr = _points[i];
      final next = i < _points.length - 1 ? _points[i + 1] : _points[i];

      final dirPrev = (curr - prev).normalize();
      final dirNext = (next - curr).normalize();

      // Average direction for smooth joins
      final dir = (dirPrev + dirNext).normalize();
      final perp = Offset(-dir.dy, dir.dx);

      final halfWidth = brush.size / 2.0;

      // Two vertices per point (left/right of stroke centerline)
      vertices.add(curr + perp * halfWidth);
      vertices.add(curr - perp * halfWidth);

      if (i > 0) {
        currentLength += (curr - prev).distance;
      }
      double progress = totalLength == 0 ? 0 : currentLength / totalLength;

      // Texture coordinates: x = progress along stroke, y = 0..1 across width
      texCoords.add(Offset(progress, 0.0));
      texCoords.add(Offset(progress, 1.0));

      // Build triangles between this segment and the previous one
      if (i > 0) {
        final base = i * 2;
        indices.addAll([base - 2, base - 1, base, base - 1, base, base + 1]);
      }
    }

    final strokeVertices = ui.Vertices.raw(
      ui.VertexMode.triangles,
      Float32List.fromList(vertices.expand((e) => [e.dx, e.dy]).toList()),
      indices: Uint16List.fromList(indices),
      textureCoordinates: Float32List.fromList(
        texCoords.expand((e) => [e.dx, e.dy]).toList(),
      ),
    );

    // --- Set shader uniforms ---
    final size = const Rect.fromLTWH(0, 0, 1000, 1000);

    shader.setFloat(0, size.width); // uSize.x
    shader.setFloat(1, size.height); // uSize.y
    shader.setFloat(2, brush.color.r.toDouble()); // uColor.r
    shader.setFloat(3, brush.color.g.toDouble()); // uColor.g
    shader.setFloat(4, brush.color.b.toDouble()); // uColor.b
    shader.setFloat(5, brush.color.a.toDouble()); // uColor.a

    final paint = Paint()..shader = shader;
    canvas.drawVertices(strokeVertices, BlendMode.srcIn, paint);
  }
}

extension Normalize on Offset {
  Offset normalize() {
    final double dist = this.distance;
    if (dist == 0) return Offset.zero;
    return Offset(dx / dist, dy / dist);
  }
}

ui.FragmentShader? _shaderInstance;
bool _hasShader = false;
bool _isLoadingShader = false;

ui.FragmentShader? getShader() {
  if (_hasShader && _shaderInstance != null) return _shaderInstance!;
  if (!_isLoadingShader) {
    _isLoadingShader = true;
    loadShader();
  }
  return null;
}

void loadShader() async {
  try {
    print('Loading shader from assets/shaders/test.frag');
    var shader = await ui.FragmentProgram.fromAsset('assets/shaders/test.frag');
    _shaderInstance = shader.fragmentShader();

    if (_shaderInstance != null) {
      print('Shader loaded successfully');
      _hasShader = true;
    } else {
      print('Failed to create fragment shader');
      _hasShader = false;
    }
  } catch (e) {
    print('Failed to load shader: $e');
    _hasShader = false;
  } finally {
    _isLoadingShader = false;
  }
}
