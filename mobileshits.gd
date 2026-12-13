extends Node2D

var dpos = [0,0];
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if OS.get_name().to_lower() != "android" and not get_parent().debuggingandroid:
		for n in get_children():
			self.remove_child(n)
			n.queue_free()
		self.queue_free()
		return
	get_tree().root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
	get_tree().root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_EXPAND
	var wsize = DisplayServer.screen_get_size()
	if OS.get_name().to_lower() == "android" or get_parent().debuggingandroid:
		if not get_parent().debuggingandroid:
			$interact.modulate.a = 0
			$medalmiddle.modulate.a = 0
			$medalright.modulate.a = 0
			$medalthing.modulate.a = 0
			$medalleft.modulate.a = 0
		dpos[0]=($scrlup.position.y)
		dpos[1]=($scrldown.position.y)
		$interact.position.x = ((wsize.x/4) - $interact.size.x/4) - 15
		$interact.position.y = ((wsize.y/2) - $interact.size.y)
		
		$medalmiddle.position.x = ((wsize.x/4) - $medalmiddle.size.x/4) + 20
		$medalmiddle.position.y = ((wsize.y/4) - $medalmiddle.size.y/4) - 20
		
		$medalleft.position = $medalmiddle.position + Vector2(-480, 0)
		$medalright.position = $medalmiddle.position + Vector2(480, 0)
		$medalthing.position.x = ((wsize.x/4) - $medalthing.size.x/4) + 20
		
		togglescrolbtn(false)
		
func togglescrolbtn(edd):
	if OS.get_name().to_lower() != "android":
		return
	$scrldown.position.y = -300
	$scrlup.position.y = -300
	if edd:
		$scrlup.position.y = dpos[0]
		$scrldown.position.y = dpos[1]
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if OS.get_name().to_lower() != "android" and not get_parent().debuggingandroid:
		return
	if get_parent().inspecting or get_parent().changingmedals or get_parent().get_node("Sprite2D").visible:
		$interact.visible = false
	else:
		$interact.visible = true
	$scrldown.visible = get_parent().get_node("Sprite2D").visible
	$scrlup.visible = get_parent().get_node("Sprite2D").visible
	$watchchange.visible = !get_parent().get_node("Sprite2D").visible
	$watchchange2.visible = !get_parent().get_node("Sprite2D").visible
	$slsc.visible = !get_parent().get_node("Sprite2D").visible
	
	$medalthing.visible = !get_parent().changingmedals
	$medalmiddle.visible = get_parent().changingmedals
	$medalleft.visible = get_parent().changingmedals
	$medalright.visible = get_parent().changingmedals
	
