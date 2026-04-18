// ============================================================
//  TOON WATER SHADER — Godot 4
//  Efek air kartun dengan gelombang, busa tepi, & kilap toon
// ============================================================
shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_back, diffuse_toon, specular_toon;

// ── Warna ────────────────────────────────────────────────────
uniform vec4  water_shallow  : source_color = vec4(0.1, 0.6, 0.9, 0.75);
uniform vec4  water_deep     : source_color = vec4(0.0, 0.15, 0.4, 0.95);
uniform vec4  foam_color     : source_color = vec4(0.95, 0.97, 1.00, 1.00);
uniform vec4  specular_color : source_color = vec4(1.00, 1.00, 1.00, 1.00);

// ── Toon Steps ───────────────────────────────────────────────
uniform int   color_steps    : hint_range(2, 6) = 3;   // Jumlah langkah warna toon
uniform float specular_size  : hint_range(0.0, 1.0) = 0.35;  // Besar kilap
uniform float specular_sharp : hint_range(1.0, 64.0) = 24.0; // Ketajaman kilap

// ── Gelombang ────────────────────────────────────────────────
uniform float wave_speed     : hint_range(0.0, 4.0) = 0.8;
uniform float wave_height    : hint_range(0.0, 0.5) = 0.12;
uniform float wave_freq_a    : hint_range(0.5, 8.0) = 2.5;
uniform float wave_freq_b    : hint_range(0.5, 8.0) = 3.8;
uniform vec2  wave_dir_a     = vec2(1.0, 0.6);
uniform vec2  wave_dir_b     = vec2(-0.7, 1.0);

// ── Busa / Foam ───────────────────────────────────────────────
uniform sampler2D foam_noise  : hint_default_white, filter_linear_mipmap, repeat_enable;
uniform float foam_amount    : hint_range(0.0, 1.0) = 0.55;
uniform float foam_scale     : hint_range(0.1, 8.0) = 2.0;
uniform float foam_speed     : hint_range(0.0, 2.0) = 0.4;
uniform float edge_width     : hint_range(0.0, 2.0) = 0.8;  // Lebar busa di tepi

// ── Normal / Riak ─────────────────────────────────────────────
uniform sampler2D normal_map1 : hint_normal, filter_linear_mipmap, repeat_enable;
uniform sampler2D normal_map2 : hint_normal, filter_linear_mipmap, repeat_enable;
uniform float normal_scale   : hint_range(0.0, 2.0) = 0.6;
uniform float normal_tile    : hint_range(0.5, 10.0) = 3.0;
uniform float normal_speed   : hint_range(0.0, 2.0) = 0.3;

// ── Kedalaman ─────────────────────────────────────────────────
uniform sampler2D depth_texture  : hint_depth_texture, filter_nearest;
uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;
uniform float depth_fade     : hint_range(0.1, 5.0) = 1.5;

// ────────────────────────────────────────────────────────────
//  Fungsi gelombang Gerstner (toon-friendly: smooth sin)
// ────────────────────────────────────────────────────────────
vec3 gerstner_wave(vec2 pos, float t, vec2 dir, float freq, float amp, float speed) {
    dir = normalize(dir);
    float k   = freq;
    float phi = speed * k;
    float f   = sin(dot(dir, pos) * k + t * phi);
    float df  = cos(dot(dir, pos) * k + t * phi);
    return vec3(
        dir.x * amp * df,   // x offset
        amp * (f * 0.5 + 0.5),  // y height
        dir.y * amp * df    // z offset
    );
}

// ────────────────────────────────────────────────────────────
//  Toon quantize: bulatkan ke N langkah
// ────────────────────────────────────────────────────────────
float toon_step(float val, int steps) {
    return floor(val * float(steps)) / float(steps);
}

// ────────────────────────────────────────────────────────────
//  VERTEX
// ────────────────────────────────────────────────────────────
varying float wave_height_out;
varying vec3  world_pos;

void vertex() {
    world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
    vec2 pos  = world_pos.xz;
    float t   = TIME * wave_speed;

    vec3 wA = gerstner_wave(pos, t, wave_dir_a, wave_freq_a, wave_height, 1.2);
    vec3 wB = gerstner_wave(pos, t, wave_dir_b, wave_freq_b, wave_height * 0.6, 0.9);

    VERTEX.y      += wA.y + wB.y;
    wave_height_out = (wA.y + wB.y) / (wave_height * 1.6);  // 0..1 untuk warna
}

// ────────────────────────────────────────────────────────────
//  FRAGMENT
// ────────────────────────────────────────────────────────────
void fragment() {
    float t = TIME;

    // ── Normal map riak dua lapis ──────────────────────────
    vec2 uv1 = world_pos.xz / normal_tile + vec2(t * normal_speed * 0.5, t * normal_speed * 0.3);
    vec2 uv2 = world_pos.xz / normal_tile * 0.7 + vec2(-t * normal_speed * 0.2, t * normal_speed * 0.4);
    vec3 n1  = texture(normal_map1, uv1).rgb * 2.0 - 1.0;
    vec3 n2  = texture(normal_map2, uv2).rgb * 2.0 - 1.0;
    vec3 riak = normalize(n1 + n2);
    NORMAL_MAP       = riak * vec3(normal_scale, normal_scale, 1.0) * 0.5 + 0.5;
    NORMAL_MAP_DEPTH = normal_scale;

    // ── Kedalaman untuk blend warna & busa tepi ─────────────
    float raw_depth  = texture(depth_texture, SCREEN_UV).r;
    vec4  ndc        = vec4(SCREEN_UV * 2.0 - 1.0, raw_depth, 1.0);
    vec4  view_pos   = INV_PROJECTION_MATRIX * ndc;
    view_pos.xyz    /= view_pos.w;
    float scene_depth = -view_pos.z;
    float frag_depth  = -VERTEX.z;
    float depth_diff  = clamp((scene_depth - frag_depth) / depth_fade, 0.0, 1.0);

    // ── Toon color blend (dangkal → dalam) ──────────────────
    float d_step  = toon_step(depth_diff, color_steps);
    float h_step  = toon_step(clamp(wave_height_out, 0.0, 1.0), color_steps);
    float blend   = clamp(d_step * 0.7 + h_step * 0.3, 0.0, 1.0);
    vec4  base    = mix(water_shallow, water_deep, blend);

    // ── Busa noise bergerak ──────────────────────────────────
    vec2 fuv1 = world_pos.xz / foam_scale + vec2(t * foam_speed * 0.4, t * foam_speed * 0.25);
    vec2 fuv2 = world_pos.xz / foam_scale * 1.3 - vec2(t * foam_speed * 0.3, t * foam_speed * 0.5);
    float fn1  = texture(foam_noise, fuv1).r;
    float fn2  = texture(foam_noise, fuv2).r;
    float foam_n = (fn1 + fn2) * 0.5;

    // ── Busa tepi (depth edge) ───────────────────────────────
    float edge = 1.0 - clamp(depth_diff / max(edge_width, 0.01), 0.0, 1.0);
    edge = smoothstep(0.1, 0.9, edge);

    // ── Gabungan busa: tepi + noise ──────────────────────────
    float foam_mask = clamp(edge + step(1.0 - foam_amount, foam_n) * 0.35, 0.0, 1.0);
    // Toon snap busa
    foam_mask = step(0.45, foam_mask);

    vec4 col = mix(base, foam_color, foam_mask);

    // ── Kilap toon (Phong toon) ──────────────────────────────
	vec3  view_dir  = normalize(CAMERA_POSITION_WORLD - world_pos);
	vec3  light_dir = normalize(vec3(0.4, 1.0, 0.3));
	vec3  half_vec  = normalize(light_dir + view_dir);

	float spec_raw  = max(dot(NORMAL, half_vec), 0.0);
	float spec_toon = step(1.0 - specular_size, pow(spec_raw, specular_sharp));
	col.rgb += specular_color.rgb * spec_toon * 0.9;

    // ── Outline gelap tipis di tepi gelombang ────────────────
    float rim = 1.0 - clamp(dot(NORMAL, normalize(VIEW)), 0.0, 1.0);
    rim = step(0.75, rim) * 0.18;
    col.rgb = mix(col.rgb, vec3(0.0), rim);

    // ── Output ───────────────────────────────────────────────
    ALBEDO      = col.rgb;
    ALPHA       = col.a;
    ROUGHNESS   = 0.08;
    METALLIC    = 0.0;
    SPECULAR    = 0.5;
}
