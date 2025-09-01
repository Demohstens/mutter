#version 460 core
#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform float uColorR;
uniform float uColorG;
uniform float uColorB;
uniform float uColorA;

out vec4 fragColor;

void main() {
    vec2 uv = FlutterFragCoord().xy / uSize;
        
    // Output the normalized coordinates as colors
    fragColor = vec4(uv.x, uv.y, 0.0, 1.0);
}