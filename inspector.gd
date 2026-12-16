extends Node2D
var curyokai = "jibanyan"
func _ready() -> void:
	self.modulate.a = 0
	self.visible = true
	$name.position.x = ((get_viewport_rect().end.x/2)- $name.size.x/2)
	$name.position.y = 10
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("return") && get_parent().inspecting == true:
		#self.visible = false
		var eh = get_tree().create_tween().tween_property(self, "modulate:a", 0, 0.25)
		get_parent().inspecting = false
	if Input.is_action_just_pressed("space") && get_parent().inspecting == true:
		if ResourceLoader.exists("res://sounds/yokai/"+curyokai+".ogg"):
			var gg = get_node("/root/Node3D/yokainame")
			gg.stream = load("res://sounds/yokai/"+curyokai+".ogg")
			gg.play()

func showMedal(yokai, curmedal = 0):
	curyokai = yokai
	var mdl = $SubViewportContainer/SubViewport/MeshInstance3D
	print("ehh")
	#var suffix := "_dream" if curmedal == 1 else ""
	
	var mat = StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	if not ResourceLoader.exists("res://medals/"+yokai+"/"+yokai+get_parent().gmedal()+".png"):
		var suff:String = ""
		for i in get_parent().allmedalsuf:
			if ResourceLoader.exists("res://medals/"+yokai+"/"+yokai+i+".png"):
				suff = i
				break
		if not ResourceLoader.exists("res://medals/"+yokai+"/"+yokai+suff+".png"):
			mat.albedo_texture = load("res://medals/2placeholder/none.png")
		else:
			mat.albedo_texture = load("res://medals/"+yokai+"/"+yokai+suff+".png")
		
	else:
		mat.albedo_texture = load("res://medals/"+yokai+"/"+yokai+get_parent().gmedal()+".png")
	mdl.set_surface_override_material(0, mat)
	var eh = get_tree().create_tween().tween_property(self, "modulate:a", 1, 0.25)
	mdl.rotation.x = 0 
	mdl.rotation.z = deg_to_rad(90)
	mdl.rotation.y = deg_to_rad(-90)
	$name.text = yokai.capitalize()	
	match yokai:
		"nyanses ii":
			$name.text = "Nyanses II"
		"neko ii gold":
			$name.text = "Neko II Gold"
		"hanako san":
			$name.text = "Hanako-san			"
			
	#$compw.text = "Compatible with"
	#if get_parent().medals.get(yokai).get("compatible") != null:
		#for i in get_parent().medals.get(yokai).get("compatible"):
			#match i:
				#"modelu":
					#$compw.text += "\n- Model U"
				#"nate":
					#$compw.text += "\n- Default"
					#
				#_:
					#$compw.text += "\n- " + i.capitalize()
				

func _process(delta: float) -> void:
	#$SubViewportContainer/SubViewport/MeshInstance3D.rotation.x += 1 * delta;
	$SubViewportContainer/SubViewport/MeshInstance3D.rotate_z(1*delta				)
func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		var eh = get_tree().create_tween().tween_property(self, "modulate:a", 0, 0.25)
		get_parent().inspecting = false
