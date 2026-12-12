shader_type spatial;
render_mode unshaded;
uniform sampler2D albedo_texture: source_color;
uniform float uTime = 1;
uniform float frequency = 5;
uniform float speed = 1;
uniform float amplitude = 0.2;
uniform float alpha = 1;


void fragment() {
	float offsetX = sin(UV.y * frequency + uTime * speed) * amplitude;
	vec2 uv2 = vec2(UV.x, UV.y);
	uv2.x += offsetX;
	vec4 tex = texture(albedo_texture, uv2);
	ALBEDO = tex.rgb;
	ALPHA = alpha;
}
