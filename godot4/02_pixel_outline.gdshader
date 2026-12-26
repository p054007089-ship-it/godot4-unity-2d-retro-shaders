// 02_pixel_outline.gdshader — Crisp 8-Direction Pixel Outline w/ Margin Guard (CC0 | Godot 4.x)
// Set add_margins = true if your sprite touches texture edges so the outline never clips.
shader_type canvas_item;

uniform vec4 outline_color : source_color = vec4(0.22, 0.95, 0.72, 1.0);
uniform float outline_width : hint_range(1.0, 4.0, 1.0) = 1.0;
uniform bool include_corners = true;
uniform bool add_margins = true;
uniform float pulse_strength : hint_range(0.0, 1.0, 0.05) = 0.35;

void vertex() {
    if (add_margins) {
        VERTEX += (UV * 2.0 - 1.0) * outline_width;
    }
}

void fragment() {
    vec2 uv = UV;
    if (add_margins) {
        vec2 margin = TEXTURE_PIXEL_SIZE * outline_width;
        uv = (UV - margin) / (1.0 - 2.0 * margin);
    }
    bool in_bounds = uv.x >= 0.0 && uv.x <= 1.0 && uv.y >= 0.0 && uv.y <= 1.0;
    vec4 base = in_bounds ? texture(TEXTURE, uv) * COLOR : vec4(0.0);
    vec2 step_uv = TEXTURE_PIXEL_SIZE * outline_width;

    float max_a = 0.0;
    vec2 dirs[8] = vec2[](
        vec2(1.0, 0.0), vec2(-1.0, 0.0), vec2(0.0, 1.0), vec2(0.0, -1.0),
        vec2(1.0, 1.0), vec2(-1.0, 1.0), vec2(1.0, -1.0), vec2(-1.0, -1.0)
    );
    int count = include_corners ? 8 : 4;
    for (int i = 0; i < count; i++) {
        vec2 suv = uv + dirs[i] * step_uv;
        if (suv.x >= 0.0 && suv.x <= 1.0 && suv.y >= 0.0 && suv.y <= 1.0) {
            max_a = max(max_a, texture(TEXTURE, suv).a);
        }
    }
    float pulse = 1.0 - pulse_strength * 0.4 * (0.5 + 0.5 * sin(TIME * 4.5));
    float outline_mask = step(0.1, max_a) * (1.0 - step(0.1, base.a));
    vec4 out_col = vec4(outline_color.rgb * pulse, outline_color.a);
    COLOR = mix(base, out_col, outline_mask);
}
