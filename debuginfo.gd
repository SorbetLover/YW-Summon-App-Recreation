extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	updateinfos()
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("debug"):
		self.visible = !self.visible

func updateinfos():
	self.text = ""
	if get_parent().language == "":
		self.text += "\nLanguage en"
	else:
		self.text += "\nLanguage " + get_parent().language
		
	if get_parent().curYokai != null:
		self.text += "\nYokai " + get_parent().curYokai.capitalize()
	self.text += "\nWatch " + get_parent().watches[get_parent().watch]
	self.text += "\nDream Colored " + str(get_parent().dream_tribecolor)
	print(get_parent().loadedmedals)
	self.text += "\nMedal Type " + str(get_parent().loadedmedals[get_parent().curmedal].get_meta("type"))
