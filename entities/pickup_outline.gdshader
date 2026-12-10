shader_type spatial;
render_mode cull_front, unshaded, shadows_disabled;

uniform vec4 ink : source_color = vec4(0.37, 0.25, 0.16, 0.40);
uniform float width_pixels = 0.8;

void vertex() {
	vec4 clip = PROJECTION_MATRIX * MODELVIEW_MATRIX * vec4(VERTEX, 1.0);
	vec2 edge = (PROJECTION_MATRIX * vec4(MODELVIEW_NORMAL_MATRIX * NORMAL, 0.0)).xy * VIEWPORT_SIZE;
	clip.xy += edge / max(length(edge), 0.001) * (2.0 * width_pixels / VIEWPORT_SIZE) * clip.w;
	POSITION = clip;
}

void fragment() {
	ALBEDO = ink.rgb;
	ALPHA = ink.a;
}
