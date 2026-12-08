extends MeshInstance3D

var lemat
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lemat = self.get_surface_override_material(0)
	self.visible = false
func getColor(tribe):
	var color:Color
	match(tribe):
		"charming":
			color = Color(1.685, 0.115, 1.114, 1.0)
		"brave":
			color = Color(1.686, 0.0, 0.0, 1.0)
		"tough":
			color = Color(1.804, 0.745, 0.0, 1.0)
		"mysterious":
			color = Color(1.274, 1.056, 0.0, 1.0)
		"eerie":
			color = Color("a833ffff")
		"slippery":
			color = Color("00ffffff")
		"shady":
			color = Color("659effff")
		"heartful":
			color = Color(0.0, 1.0, 0.0)
		"kaima":
			color = Color("FFFFFF")
		"enma":
			color = Color("9c00ffff")
		_:
			color = Color(1.496, 0.0, 0.0, 1.0)
	return color
	
var loopalp = false
var colorinterp = false
var colorinterptarg:Color = Color(0,0,0)
func anim(wich, availabletime, songtime):
	forcealphafade = false
	
	print(availabletime)
	if wich == true:
		#self.scale.y  = 0.05
		#self.position.z = -0.209
		self.visible = true

		lemat.albedo_color = getColor("none")
		lemat.albedo_color.a = 0
		lemat.emission = getColor("none")
		get_tree().create_tween().tween_property(lemat, "albedo_color:a", 1, 0.1)
		await(get_tree().create_timer(availabletime/8).timeout)
		colorinterp = true
		#get_tree().create_tween().tween_property(lemat, "albedo_color", getColor("mysterious"), availabletime/7)
		#get_tree().create_tween().tween_property(lemat, "emission", getColor("mysterious"), availabletime/7)
		colorinterptarg = getColor("mysterious")
		await(get_tree().create_timer(availabletime/8).timeout)
		#get_tree().create_tween().tween_property(lemat, "albedo_color", getColor("tough"), availabletime/7)
		#get_tree().create_tween().tween_property(lemat, "emission", getColor("tough"), availabletime/7)
		colorinterptarg = getColor("tough")
		await(get_tree().create_timer(availabletime/8).timeout)
		colorinterptarg = getColor("heartful")
		#get_tree().create_tween().tween_property(lemat, "albedo_color", getColor("heartful"), availabletime/7)
		#get_tree().create_tween().tween_property(lemat, "emission", getColor("heartful"), availabletime/7)
		await(get_tree().create_timer(availabletime/8).timeout)
		#get_tree().create_tween().tween_prop;erty(lemat, "albedo_color", getColor("shady"), availabletime/7)
		#get_tree().create_tween().tween_property(lemat, "emission", getColor("shady"), availabletime/7)
		colorinterptarg = getColor("shady")
		await(get_tree().create_timer(availabletime/8).timeout)
		#get_tree().create_tween().tween_property(lemat, "albedo_color", getColor("slippery"), availabletime/7)
		#get_tree().create_tween().tween_property(lemat, "emission", getColor("slippery"), availabletime/7)
		colorinterptarg = getColor("slippery")
		await(get_tree().create_timer(availabletime/8).timeout)
		#get_tree().create_tween().tween_property(lemat, "albedo_color", getColor("eerie"), availabletime/7)
		#get_tree().create_tween().tween_property(lemat, "emission", getColor("eerie"), availabletime/7)
		colorinterptarg = getColor("eerie")
		await(get_tree().create_timer(availabletime/8).timeout)
		colorinterptarg = getColor(get_parent().getyokai().get("tribe"))
		#get_tree().create_tween().tween_property(lemat, "albedo_color", getColor(get_parent().getyokai().get("tribe")), availabletime/7)
		#get_tree().create_tween().tween_property(lemat, "emission", getColor(get_parent().getyokai().get("tribe")), availabletime/7)
		loopalp = true		
		await(get_tree().create_timer(songtime).timeout)
		loopalp = false
		get_tree().create_tween().tween_property(lemat, "albedo_color:a", 0, 0.5)
		colorinterp = false
		 
	else:
		loopalp = false
		get_tree().create_tween().tween_property(lemat, "albedo_color:a", 0, availabletime/7)
		
		#var sc = get_tree().create_tween()
		#sc.tween_property(lemat, "albedo_color:a", 0, 0.5)
		#sc.tween_callback(func():
			#self.visible = false
		#)
		#
var forcealphafade:bool = false
var calf:float = 255.0
func animalt():
	#return
	forcealphafade = false
	self.visible = true
	
	var availabletime = 2.8
	#self.scale.y  = 0.05
	#self.position.z = -0.209

	lemat.albedo_color = getColor("none")
	lemat.albedo_color.a = 0
	lemat.emission = getColor("none")
	get_tree().create_tween().tween_property(lemat, "albedo_color:a", 1, 0.1)
	await(get_tree().create_timer(availabletime/8).timeout)
	colorinterp = true
	colorinterptarg = getColor("mysterious")
	await(get_tree().create_timer(availabletime/8).timeout)
	colorinterptarg = getColor("tough")
	await(get_tree().create_timer(availabletime/7).timeout)
	colorinterptarg = getColor("heartful")
	await(get_tree().create_timer(availabletime/4).timeout)
	colorinterptarg = getColor("shady")
	await(get_tree().create_timer(availabletime/3).timeout)
	colorinterptarg = getColor("slippery")
	await(get_tree().create_timer(availabletime/2).timeout)
	colorinterptarg = getColor("eerie")
	forcealphafade = true
	calf = 1
	await(get_tree().create_timer(availabletime/1).timeout)
	self.visible = false
var _jancu = 0
var _jimin = 0
func _process(delta: float) -> void:
	if loopalp:
		_jancu+=delta * 8
		lemat.albedo_color.a = 0.5 + 0.5 * sin(_jancu)
	if colorinterp:
		_jimin = delta*4
		if not forcealphafade:
			lemat.albedo_color.r = lerp(lemat.albedo_color.r, colorinterptarg.r, _jimin)
			lemat.albedo_color.g = lerp(lemat.albedo_color.g, colorinterptarg.g, _jimin)
			lemat.albedo_color.b = lerp(lemat.albedo_color.b, colorinterptarg.b, _jimin)
			lemat.emission.r = lerp(lemat.albedo_color.r, colorinterptarg.r, _jimin)
			lemat.emission.g = lerp(lemat.albedo_color.g, colorinterptarg.g, _jimin)
			lemat.emission.b = lerp(lemat.albedo_color.b, colorinterptarg.b, _jimin)	
		if forcealphafade:
			calf = lerp(calf, 0.0, delta)
			lemat.albedo_color.a = calf
