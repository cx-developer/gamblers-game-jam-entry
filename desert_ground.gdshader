shader_type spatial;
render_mode diffuse_lambert, specular_disabled;

uniform vec4 dusty_tan : source_color = vec4(0.67, 0.60, 0.50, 1.0);
uniform vec4 ochre : source_color = vec4(0.61, 0.52, 0.43, 1.0);
uniform vec4 clay : source_color = vec4(0.52, 0.43, 0.39, 1.0);
uniform vec4 ink : source_color = vec4(0.31, 0.22, 0.19, 1.0);
uniform vec4 pale_sand : source_color = vec4(0.76, 0.69, 0.57, 1.0);

varying vec2 world_xz;

vec2 cell_random(vec2 p) {
	vec3 h = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
	h += dot(h, h.yzx + 33.33);
	return fract((h.xx + h.yz) * h.zy);
}

float noise_at(vec2 p) {
	vec2 id = floor(p);
	vec2 f = fract(p);
	vec2 w = f * f * (3.0 - 2.0 * f);
	return mix(mix(cell_random(id).x, cell_random(id + vec2(1, 0)).x, w.x),
			mix(cell_random(id + vec2(0, 1)).x, cell_random(id + vec2(1)).x, w.x), w.y);
}

// The gap between the two nearest clay-cell centers vanishes at a fissure.
float crack_distance(vec2 p) {
	vec2 id = floor(p);
	vec2 f = fract(p);
	float nearest = 8.0;
	float second = 8.0;
	for (int y = -1; y <= 1; y++) {
		for (int x = -1; x <= 1; x++) {
			vec2 cell = vec2(float(x), float(y));
			vec2 offset = cell + 0.16 + 0.68 * cell_random(id + cell) - f;
			float d = dot(offset, offset);
			second = min(second, max(nearest, d));
			nearest = min(nearest, d);
		}
	}
	return second - nearest;
}

float edge_mask(float d, float aa) {
	return 1.0 - smoothstep(-aa, aa, d);
}

vec3 scatter_stones(vec3 sand, vec2 p, float aa) {
	vec2 id = floor(p);
	vec2 seed = cell_random(id);
	vec2 q = fract(p) - mix(vec2(0.20), vec2(0.80), seed);
	float turn = seed.x * 6.283;
	q = mat2(vec2(cos(turn), sin(turn)), vec2(-sin(turn), cos(turn))) * q;
	float size = mix(0.025, 0.145, seed.y * seed.y);
	// Three pairs of faces give the stones chipped, asymmetric silhouettes.
	float shape = max(abs(q.y + q.x * 0.18) * 1.45,
			max(abs(q.x + q.y * 0.42), abs(q.x - q.y * 1.1) * 0.82));
	float d = shape - size;
	vec3 face = mix(clay.rgb, dusty_tan.rgb, seed.x);
	face = mix(face * 0.78, face, smoothstep(-aa, aa, q.y + q.x * 0.28 + size * 0.18));
	face = mix(face, pale_sand.rgb, 0.65 * smoothstep(-aa, aa, q.y - q.x * 0.3 - size * 0.28));
	vec3 pebble = mix(mix(sand, ink.rgb, edge_mask(d, aa)), face, edge_mask(d + size * 0.20, aa));
	return mix(sand, pebble, smoothstep(0.32, 0.58, seed.x) * (1.0 - smoothstep(size, size * 3.0, aa)));
}

void vertex() {
	world_xz = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xz;
}

void fragment() {
	vec2 p = world_xz;
	float pixel = max(length(fwidth(p)), 0.001);
	float wash = noise_at(p * 0.075 + vec2(8.7, 2.1));
	float brush = noise_at(p * vec2(0.52, 0.83));
	float pigment = wash * 0.74 + brush * 0.26;
	// Wind-stretched brush marks with crisp, pixel-filtered paint boundaries.
	vec2 grain = vec2(dot(p, vec2(0.92, -0.36)), dot(p, vec2(0.36, 0.92)));
	float paint = noise_at(grain * vec2(0.19, 0.68) + vec2(0.0, wash * 1.8)) * 0.54 + pigment * 0.46;
	float edge = max(fwidth(paint), 0.005);
	vec3 sand = mix(ochre.rgb, dusty_tan.rgb, 0.44 + 0.43 * smoothstep(0.52-edge, 0.52+edge, paint));
	float clay_patch = 1.0 - smoothstep(0.38-edge, 0.38+edge, paint);
	sand = mix(sand, clay.rgb, clay_patch * 0.31);
	float flecks = noise_at(p * vec2(3.2, 6.4) + brush);
	sand = mix(sand, pale_sand.rgb, 0.13 * smoothstep(0.64, 0.79, flecks)
			* (1.0 - smoothstep(0.05, 0.20, pixel)));

	// Broken pairs of windward highlights and lee-side strokes.
	float wind = dot(p, vec2(0.36, 0.92)) * 1.22 + wash * 3.2 + brush * 0.32;
	float ridge = abs(fract(wind) - 0.5);
	float stroke = smoothstep(0.48, 0.72, brush) * smoothstep(0.30, 0.60, wash);
	float line_aa = clamp(fwidth(wind), 0.004, 0.15);
	sand = mix(sand, clay.rgb, 0.52 * stroke * edge_mask(ridge - 0.045, line_aa));
	sand = mix(sand, pale_sand.rgb, 0.53 * stroke * edge_mask(abs(fract(wind + 0.09) - 0.5) - 0.035, line_aa));

	vec2 fracture_uv = p * 0.83 + vec2(brush * 0.58 + flecks * 0.045, wash * 0.66);
	float fissure = crack_distance(fracture_uv);
	float crack_aa = clamp(fwidth(fissure) * 0.65, 0.003, 0.085);
	float exposed = (1.0 - smoothstep(0.28, 0.43, pigment)) * smoothstep(0.27, 0.55, brush)
			* (1.0 - smoothstep(0.10, 0.30, pixel));
	sand = mix(sand, pale_sand.rgb, 0.50 * exposed * edge_mask(fissure - 0.065, crack_aa));
	sand = mix(sand, ink.rgb, 0.88 * exposed * edge_mask(fissure - 0.026, crack_aa));

	sand = scatter_stones(sand, p * 0.89, pixel * 0.45);
	ALBEDO = scatter_stones(sand, p * 1.85 + vec2(9.7, 3.4), pixel * 0.93);
	ROUGHNESS = 1.0;
}
