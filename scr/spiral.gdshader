shader_type spatial;
uniform sampler2D albedo_texture: source_color;
uniform float range = 1.0;
uniform vec4 colort = vec4(0.0,0.0,0.0,0.0);
uniform float areplace = 1.0;
void fragment() {
	if(UV.x <= -6.-range){
		discard;
	}
	if (UV.x <= 4.0-range) {
		vec2 uv2 = vec2(UV.x, UV.y);
		vec4 tex = texture(albedo_texture, uv2);
		ALPHA = (tex.a) * areplace;
		EMISSION = colort.rgb;
	} else {
		vec4 tex = texture(albedo_texture, UV);
		ALPHA = tex.a * smoothstep((4.0-range) + 0.1, 4.0-range, UV.x);
		ALBEDO = tex.rgb;
	}
	ALBEDO.r = colort.r;
	ALBEDO.g = colort.g;
	ALBEDO.b = colort.b;
	ALPHA = ALPHA * areplace;
}
