extends Node3D
var doinganim:bool = false
var fadeout:bool = false
var mat:StandardMaterial3D
@onready var glow = get_parent().get_node("OmniLight3D")
func _ready() -> void:
	mat = load("res://watches/spiral/Material.tres")
	$Spiral_003.set_surface_override_material(0, mat)
	self.visible = false
	mat.albedo_color.a = 0
	#get_parent().get_node()
	glow.light_energy = 0
	glow.visible = false
func _process(delta: float) -> void:
	if doinganim:
		if not fadeout and not glow.light_energy > 16:
			#glow.light_energy += delta*5
			glow.light_energy = lerp(glow.light_energy, 1.0, delta)
		self.rotation.y += delta*10
		self.scale.x += delta*1.5
		self.scale.y += delta*1.1
		self.scale.z += delta*1.5
		if fadeout:
			#mat.albedo_color.a -= delta*0.75
			mat.albedo_color.a = lerp(mat.albedo_color.a, 0.0, delta*6) 
			#glow.light_energy -= delta*0.75
			glow.light_energy = mat.albedo_color.a
		if fadeout and glow.light_energy < 0.05:
			glow.visible = false
func anim(delay):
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
	
	glow.light_energy = 0
	glow.light_color = color
	mat.emission = color
	mat.albedo_color = color
	self.visible = true
	mat.albedo_color.a = 1
	self.scale = Vector3(0.3,0.3,0.3)
	self.rotation.y = 0
	await(get_tree().create_timer(delay).timeout)
	doinganim = true
	await(get_tree().create_timer(1.8).timeout)
	fadeout = true
func stop():
	glow.visible = false
	glow.light_energy = 0
	fadeout = false
	doinganim = false
	self.visible = false
	mat.albedo_color.a = 0
