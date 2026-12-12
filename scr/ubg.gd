extends MeshInstance3D

var alpha:float = 0.0
var shader:ShaderMaterial
var uTime:float = 0.0
func _ready() -> void:
	#self.get_surface_override_material(0).set_shader_p
	shader = self.get_surface_override_material(0)
	shader.set_shader_parameter("alpha", alpha)
func anim(wi:bool = false) -> void:
	if wi == true:
		get_tree().create_tween().tween_property(self, "alpha", 1, 0.2)
	else:
		get_tree().create_tween().tween_property(self, "alpha", 0, 0.2)
		
func _process(delta: float) -> void:
	uTime += delta * 0.5
	shader.set_shader_parameter("alpha", alpha)
	shader.set_shader_parameter("uTime", uTime)
	
