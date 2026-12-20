extends Node3D

#metallic 1 spec 1
#rough 1
#emission red mult 2
func _ready() -> void:
	for i in get_children():
		i.visible = false
func toggle(dd):
	for i in get_children():
		i.visible = dd
var won = false
var maxloop = 1
var maxloope = 1
var loopt = 0.05
var backw = false
var loop = false
var curtime = 0
var curthing = 1
var ellop = 0
var elap = 0
var songlen = 0

var tbt = 1
var resultlight = 0
var clight:int = 0;
var lightlerp:float = 0
#var elapmult = 0.0
func _process(delta: float) -> void:

	if loop:
		lightlerp = lerp(lightlerp, float(maxloope*2), (1/songlen)*delta)
		var clight = wrapi(lightlerp, 1, 9)
		for i in get_children():
			i.visible = false;
		get_node("light"+str(clight)).visible = true
func sequence(wich):
	if get_parent().dream_tribecolor == true:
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
				color = Color("a300ffff")
			_:
				color = Color(1.496, 0.0, 0.0, 1.0)
		for i in get_children():
			var mi := i as MeshInstance3D
			var mat := StandardMaterial3D.new()
			mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			mat.albedo_color = color
			mat.emission = color
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			if i.name == "lightrot":
				i.get_node("lightrotd").material_override = mat
				mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
				continue
			mi.material_override = mat		
	else:
		var color = Color(1.496, 0.0, 0.0, 1.0)
		for i in get_children():
			var mi := i as MeshInstance3D
			var mat := StandardMaterial3D.new()
			mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			mat.albedo_color = color
			mat.emission = color
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			if i.name == "lightrot":
				mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
				i.get_node("lightrotd").material_override = mat
				continue
			mi.material_override = mat	
			

	if wich == -1:
		for i in get_children():
			if i.name == "lightrot":
				i.get_node("lightrotd").visible = true
				i.get_node("lightrotd").material_override.a = 1
				continue
			i.visible = false
			i.material_override.albedo_color.a = 1
		#tbt = 0.4
		tbt = get_node("/root/Node3D/AudioStreamPlayer2D").stream.get_length() / 14
		var eff = 1
		await get_tree().create_timer(0.25).timeout
		await get_tree().create_timer(tbt).timeout
		for i in get_children():
			i.visible = false
		$light1.visible = true
		
		await get_tree().create_timer(tbt).timeout
		for i in get_children():
			i.visible = false
		$light2.visible = true
		$light8.visible = true
		
		await get_tree().create_timer(tbt).timeout
		for i in get_children():
			i.visible = false
		$light3.visible = true
		$light7.visible = true
		
		await get_tree().create_timer(tbt).timeout
		for i in get_children():
			i.visible = false
		$light4.visible = true
		$light6.visible = true
		
		await get_tree().create_timer(tbt).timeout
		for i in get_children():
			i.visible = false
		$light5.visible = true
		
		await get_tree().create_timer(tbt).timeout
		
		for i in get_children():
			i.visible = false
		
		await get_tree().create_timer(tbt).timeout
			
		$light1.visible = true
		$light2.visible = true
		await get_tree().create_timer(tbt).timeout
		$light3.visible = true
		$light4.visible = true
		await get_tree().create_timer(tbt).timeout
		$light5.visible = true
		$light6.visible = true
		await get_tree().create_timer(tbt).timeout
		$light7.visible = true
		$light8.visible = true
		await get_tree().create_timer(tbt).timeout
		$light5.visible = true
		$light6.visible = true
		await get_tree().create_timer(tbt).timeout
		$light7.visible = true
		$light8.visible = true
		await get_tree().create_timer(tbt).timeout
		$light5.visible = true
		$light6.visible = true
		await get_tree().create_timer(tbt).timeout
		$light7.visible = true
		$light8.visible = true
		tbt = 0.3
		for e in range(1,9):
			var ff = get_tree().create_tween().tween_property(get_node("light"+str(e)), "material_override:albedo_color:a", 0, tbt)
		
		await get_tree().create_timer(tbt).timeout	
		#tbt = 
		
		var eh = true
		for i in range(6):
			print("eh")
			for e in range(1,9):
				get_node("light"+str(e)).visible = true
				if eh:
					var ff = get_tree().create_tween().tween_property(get_node("light"+str(e)), "material_override:albedo_color:a", 1, tbt)
				else:
					var ff = get_tree().create_tween().tween_property(get_node("light"+str(e)), "material_override:albedo_color:a", 0, tbt)
			await get_tree().create_timer(tbt + 0.1).timeout	
			eh = !eh
		
		#await get_tree().create_timer(tbt).timeout
		#for i in get_children():
			#i.visible = true
		#await get_tree().create_timer(tbt).timeout
		#for i in get_children():
			#i.visible = false
		#await get_tree().create_timer(tbt).timeout
		#for i in get_children():
			#i.visible = true
		#await get_tree().create_timer(tbt).timeout
		#for i in get_children():
			#i.visible = false
		#await get_tree().create_timer(tbt).timeout
		#for i in get_children():
			#i.visible = true
		#await get_tree().create_timer(tbt).timeout
		#for i in get_children():
			#i.visible = false
		#await get_tree().create_timer(tbt).timeout
		#for i in get_children():
			#i.visible = true
		#await get_tree().create_timer(tbt).timeout
		#for i in get_children():
			#i.visible = false
			
	if wich == 0:
		tbt = 0.9
		
		for i in get_children():
			i.visible = false
		var eff = 1
		await get_tree().create_timer(1).timeout
		$light1.visible = true
		$light2.visible = true
		await get_tree().create_timer(tbt).timeout
		$light3.visible = true
		$light4.visible = true
		await get_tree().create_timer(tbt).timeout
		$light5.visible = true
		$light6.visible = true
		await get_tree().create_timer(tbt).timeout
		$light7.visible = true
		$light8.visible = true
		res()

	elif wich == 1:
		for i in get_children():
			if i.name == "lightrot":
				i.get_node("lightrotd").visible = false
				i.get_node("lightrotd").material_override.albedo_color.a = 1
				continue
			i.visible = false
			i.material_override.albedo_color.a = 1
		curthing   = 1
		curtime    = 0.0
		elap       = 0.0
		ellop      = 0
		loopt      = 0.05
		lightlerp = 0.0
		#maxloop    = randi_range(64+22, 82+22) + 128  
		maxloope = int(songlen) * 20 + randi_range(0, 8)
		#maxloop = int(songlen) * 20 + randi_range(0, 8)
		loop       = true
		#elapmult = 1
		#print(songlen)
		#get_tree().create_tween().tween_property(self, "elapmult", 0.05, songlen)
		
	elif wich == 2:
		loop = false
		#for i in get_children():
			#i.visible = false
	
	elif wich == 3:
		tbt = 0.9
		for i in get_children():
			i.visible = false
		await get_tree().create_timer(1).timeout
		$light8.visible = true
		$light7.visible = true
		await get_tree().create_timer(tbt).timeout
		$light6.visible = true
		$light5.visible = true
		await get_tree().create_timer(tbt).timeout
		$light4.visible = true
		$light3.visible = true
		await get_tree().create_timer(tbt).timeout
		$light2.visible = true
		$light1.visible = true
		await get_tree().create_timer(tbt).timeout
		
		tbt = 0.5
		var eh = false
		for i in range(8):
			for e in range(1,9):
				get_node("light"+str(e)).visible = true
				if eh:
					var ff = get_tree().create_tween().tween_property(get_node("light"+str(e)), "material_override:albedo_color:a", 1, tbt / 4)
				else:
					var ff = get_tree().create_tween().tween_property(get_node("light"+str(e)), "material_override:albedo_color:a", 0, tbt / 4)
			await get_tree().create_timer(tbt + 0.1).timeout	
			eh = !eh
		
		res()

func res():
		await get_tree().create_timer(get_node("/root/Node3D/yokainame").stream.get_length() + 0.3).timeout
		for e in range(1,9):
			var ff = get_tree().create_tween().tween_property(get_node("light"+str(e)), "material_override:albedo_color:a", 0, 0.25)
		
		await get_tree().create_timer(1).timeout
		for i in get_children():
			if i.name == "lightrot":
				i.get_node("lightrotd").visible = false
				i.get_node("lightrotd").material_override.albedo_color.a = 0
				continue
			i.visible = false
			i.material_override.albedo_color.a = 1
