shader_type spatial;
uniform sampler2D albedo_texture: source_color;
uniform float range = 1.0;
uniform vec4 colort = vec4(0.0,0.0,0.0,0.0);
uniform float areplace = 1.0;
uniform float hue : hint_range(0.0, 1.0) = 0.0;
////// https://github.com/paddy-exe/ShaderFunction-Extras/blob/main/addons/ShaderFunction-Extras/Color/color_adjustment.gdshaderinc
vec3 hsv_to_rgb(vec3 color) {
	vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
	vec3 p = abs(fract(color.xxx + K.xyz) * 6.0 - K.www);
	return color.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), color.y);
}
void fragment() {
	vec3 col = vec3(UV.x*0.4, 1.0, 1.0);
	EMISSION = hsv_to_rgb(col) * 2.;
	if (UV.x <= 4.0-range) {
		vec2 uv2 = vec2(UV.x, UV.y);
		vec4 tex = texture(albedo_texture, uv2);
		ALPHA = (tex.a) * areplace;
	} else {
		vec4 tex = texture(albedo_texture, UV);
		ALPHA = tex.a * smoothstep((4.0-range) + 0.1, 4.0-range, UV.x);
		ALBEDO = tex.rgb;
	}

	ALBEDO = hsv_to_rgb(col);
	ALPHA = ALPHA * areplace;
}
