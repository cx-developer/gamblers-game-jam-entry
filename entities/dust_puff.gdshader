shader_type spatial;
render_mode unshaded, cull_disabled;

// Read the painted artwork as a value mask. The lifetime ramp supplies the pigment.
uniform sampler2D puff_art : filter_nearest_mipmap, repeat_disable;
varying float tail;

void vertex() {
	tail = smoothstep(0.65, 0.96, INSTANCE_CUSTOM.y);
	float a = INSTANCE_CUSTOM.x;
	float size = length(MODEL_MATRIX[0].xyz);
	MODELVIEW_MATRIX = mat4(vec4(size * cos(a), size * sin(a), 0.0, 0.0),
			vec4(-size * sin(a), size * cos(a), 0.0, 0.0),
			vec4(0.0, 0.0, size, 0.0), MODELVIEW_MATRIX[3]);
}

void fragment() {
	vec4 paint = texture(puff_art, UV, tail * 2.4);
	float shade = clamp(paint.r * 1.75 - 0.31, 0.32, 1.10);
	ALBEDO = COLOR.rgb * mix(shade, 1.0, tail * 0.90);
	ALPHA = COLOR.a * paint.a;
}
