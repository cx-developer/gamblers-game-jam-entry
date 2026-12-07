shader_type spatial;

uniform sampler2D noise;
uniform vec4 basic_color : source_color;
uniform float noise_scale : hint_range(0.0, 100.0, 0.01);

varying vec3 world_pos;

float hash21(vec2 p) {
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

float value_noise(vec2 p) {
    vec2 cell = floor(p);
    vec2 f = fract(p);

    // Smooth interpolation within each grid cell.
    f = f * f * (3.0 - 2.0 * f);

    float a = hash21(cell);
    float b = hash21(cell + vec2(1.0, 0.0));
    float c = hash21(cell + vec2(0.0, 1.0));
    float d = hash21(cell + vec2(1.0, 1.0));

    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}


void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.)).xyz;
}

void fragment() {
	float noise_value = value_noise(world_pos.xz * 0.06);
	noise_value = pow(noise_value, 0.65);
	float band = floor(noise_value * 4.) / 3.;
	float brightness = mix(0.9, 1., band);
	
	float grain = value_noise(world_pos.xz * 8.);
	brightness *= 1.0 + (grain * 2.0 - 1.0) * 0.04;
	vec3 color = (brightness * basic_color).rgb;
	
	ALBEDO = color;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
