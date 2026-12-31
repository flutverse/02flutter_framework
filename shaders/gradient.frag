#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform float uPhase;

out vec4 fragColor;

void main() {
  vec2 uv = FlutterFragCoord().xy / uSize;
  float wave = 0.5 + 0.5 * sin((uv.x + uv.y) * 10.0 + uPhase);

  vec3 startColor = vec3(0.0, 0.302, 0.251);
  vec3 endColor = vec3(0.502, 0.796, 0.769);
  vec3 color = mix(startColor, endColor, wave);

  fragColor = vec4(color, 1.0);
}
