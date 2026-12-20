extends Node3D
var doinganim:bool = false
var fadeout:bool = false
var mat:ShaderMaterial
var range:float = 8.0
@onready var glow = get_parent().get_node("OmniLight3D")
func _ready() -> void:
	#mat = load("res://watches/spiral/Material.tres")
	mat = ShaderMaterial.new()
	mat.shader = load("res://scr/spiral.gdshader")
	
	$Spiral_003.set_surface_override_material(0, mat)
	self.visible = false
	glow.light_energy = 0
	glow.visible = false
	range = 8
	mat.set_shader_parameter("range", 8)
	self.scale = Vector3(2.7,2.7,2.7)
var areplace:float = 1.0
func _process(delta: float) -> void:
	#print(mat.get_shader_parameter("range"))
	if doinganim:
		range -= delta * 4
	if doinganim and not fadeout:
		#range -= delta
		#range = 4
		glow.light_energy = lerp(glow.light_energy, 1.0, delta)
	if fadeout:
		areplace = lerp(areplace, 0.0, delta * 3)
		glow.light_energy = lerp(glow.light_energy, 0.0, delta*3)
		
	mat.set_shader_parameter("range", range)
	mat.set_shader_parameter("areplace", areplace)
	mat.set_shader_parameter("albedo_texture", load("res://watches/spiral_spiral.png"))

func anim(delay):
	range = 8
	areplace = 1
	mat.set_shader_parameter("range", 8)

	var color: Color
	match(get_parent().getyokai().get("tribe")):
		"charming":
			color = Color(1.311, 0.0, 0.863, 1.0)
		"brave":
			color = Color(1.686, 0.0, 0.0, 1.0)
		"tough":
			color = Color(1.804, 0.745, 0.0, 1.0)
		"mysterious":
			color = Color(1.274, 1.056, 0.0, 1.0)
		"eerie":
			color = Color("f94dffff")
		"slippery":
			color = Color("00ffffff")
		"shady":
			color = Color("659effff")
		"heartful":
			color = Color(0.5, 1.437, 0.0, 1.0)
		"kaima":
			color = Color("FFFFFF")
		"enma":
			color = Color("5900b6ff")
		_:
			color = Color(1.496, 0.0, 0.0, 1.0)
	glow.visible = true
	mat.set_shader_parameter("colort", color)
	glow.light_color = color
	self.visible = true
	self.rotation.y = 0
	await(get_tree().create_timer(delay).timeout)
	mat.set_shader_parameter("range", 8)
	doinganim = true

	await(get_tree().create_timer(3).timeout)
	fadeout = true
func stop():
	glow.visible = false
	glow.light_energy = 0
	fadeout = false
	doinganim = false
	self.visible = false
