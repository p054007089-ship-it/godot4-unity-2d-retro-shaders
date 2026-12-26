// 01_hit_flash.gdshader — Instant Damage Hit Flash (CC0 | Godot 4.x)
// Attach to Sprite2D / AnimatedSprite2D ShaderMaterial. Animate flash_amount 1.0 -> 0.0 on hit.
shader_type canvas_item;

uniform vec4 flash_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float flash_amount : hint_range(0.0, 1.0, 0.01) = 0.85;
uniform float pulse_speed : hint_range(0.0, 20.0, 0.5) = 0.0;
uniform float rim_boost : hint_range(0.0, 1.0, 0.01) = 0.25;

void fragment() {
    vec4 tex = texture(TEXTURE, UV) * COLOR;
    float pulse = pulse_speed > 0.01 ? (0.5 + 0.5 * sin(TIME * pulse_speed)) : 1.0;
    float amt = clamp(flash_amount * pulse, 0.0, 1.0);
    // Optional bright silhouette rim during damage frame
    float edge = 0.0;
    if (rim_boost > 0.01 && tex.a > 0.1) {
        float a_up = texture(TEXTURE, UV + vec2(0.0, -TEXTURE_PIXEL_SIZE.y)).a;
        float a_dn = texture(TEXTURE, UV + vec2(0.0, TEXTURE_PIXEL_SIZE.y)).a;
        float a_lf = texture(TEXTURE, UV + vec2(-TEXTURE_PIXEL_SIZE.x, 0.0)).a;
        float a_rt = texture(TEXTURE, UV + vec2(TEXTURE_PIXEL_SIZE.x, 0.0)).a;
        edge = clamp(1.0 - min(min(a_up, a_dn), min(a_lf, a_rt)), 0.0, 1.0);
    }
    vec3 col = mix(tex.rgb, flash_color.rgb, clamp(amt + edge * rim_boost * amt, 0.0, 1.0));
    COLOR = vec4(col, tex.a);
}
