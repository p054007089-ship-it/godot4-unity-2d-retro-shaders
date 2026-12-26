// 03_noise_dissolve.gdshader — Procedural Fire-Edge Dissolve (Zero Noise Texture | CC0 | Godot 4.x)
shader_type canvas_item;

uniform float dissolve_amount : hint_range(0.0, 1.0, 0.01) = 0.42;
uniform float noise_scale : hint_range(2.0, 32.0, 1.0) = 12.0;
uniform float edge_width : hint_range(0.01, 0.3, 0.01) = 0.10;
uniform vec4 burn_color : source_color = vec4(1.0, 0.42, 0.17, 1.0);
uniform vec4 core_color : source_color = vec4(1.0, 0.92, 0.55, 1.0);
uniform bool pixel_snap = true;

float hash21(vec2 p) {
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

float vnoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    float a = hash21(i);
    float b = hash21(i + vec2(1.0, 0.0));
    float c = hash21(i + vec2(0.0, 1.0));
    float d = hash21(i + vec2(1.0, 1.0));
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

float fbm(vec2 p) {
    float v = 0.0;
    float a = 0.5;
    for (int i = 0; i < 4; i++) {
        v += a * vnoise(p);
        p *= 2.03;
        a *= 0.5;
    }
    return v;
}

void fragment() {
    vec4 tex = texture(TEXTURE, UV) * COLOR;
    vec2 nuv = pixel_snap ? floor(UV / TEXTURE_PIXEL_SIZE) * TEXTURE_PIXEL_SIZE : UV;
    float n = fbm(nuv * noise_scale);
    float thresh = dissolve_amount * (1.0 + edge_width);
    if (n < thresh - edge_width) {
        discard;
    }
    float edge_factor = 1.0 - smoothstep(thresh - edge_width, thresh, n);
    vec3 fire = mix(burn_color.rgb, core_color.rgb, edge_factor * edge_factor);
    vec3 col = mix(tex.rgb, fire * 1.45, step(0.05, edge_factor) * step(0.01, dissolve_amount));
    COLOR = vec4(col, tex.a);
}
