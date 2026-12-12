shader_type spatial;
uniform sampler2D albedo_texture: source_color;
uniform float range = 1.0;
uniform vec4 colort = vec4(0.0,0.0,0.0,0.0);
uniform float areplace = 1.0;
void fragment() {
	if (UV.x <= 4.0-range) {
		vec4 tex = texture(albedo_texture, UV);
		ALBEDO = tex.rgb;
		ALBEDO.r = colort.r;
		ALBEDO.g = colort.g;
		ALBEDO.b = colort.b;
		ALPHA = tex.a * areplace;
		EMISSION = colort.rgb;
	} else {
		ALPHA = 0.0;
	}
}
