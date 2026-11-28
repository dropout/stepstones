// Domain-warped fbm, technique by Inigo Quilez: https://iquilezles.org/articles/warp/

#version 460 core

// highp avoids banding in the sin-based hash on mobile GPUs.
precision highp float;

#include <flutter/runtime_effect.glsl>

uniform vec2 iResolution;
uniform float iTime;
// Animation speed multiplier.
uniform float speed;
// Swirl size multiplier: >1 enlarges, <1 shrinks.
uniform float swirlScale;

uniform vec3 colorDark;
uniform vec3 colorPrimary;
uniform vec3 colorAccent;

out vec4 fragColor;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    return mix(
        mix(hash(i), hash(i + vec2(1.0, 0.0)), u.x),
        mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x),
        u.y
    );
}

float fbm(vec2 p) {
    float v = 0.0;
    float a = 0.5;
    for (int i = 0; i < 5; i++) {
        v += a * noise(p);
        p *= 2.0;
        a *= 0.5;
    }
    return v;
}

void main() {
    // Normalize by height so the pattern scale is independent of button width.
    vec2 uv = FlutterFragCoord().xy / iResolution.y * 1.4 / swirlScale;
    float t = iTime * 0.15 * speed;

    vec2 q = vec2(fbm(uv + t), fbm(uv + vec2(5.2, 1.3) - t));
    vec2 r = vec2(
        fbm(uv + 3.0 * q + vec2(1.7, 9.2) + t * 1.5),
        fbm(uv + 3.0 * q + vec2(8.3, 2.8))
    );
    float v = fbm(uv + 3.0 * r);

    vec3 col = mix(colorDark, colorPrimary, smoothstep(0.2, 0.6, v));
    col = mix(col, colorAccent, smoothstep(0.5, 0.85, length(q) * v));

    fragColor = vec4(col, 1.0);
}
