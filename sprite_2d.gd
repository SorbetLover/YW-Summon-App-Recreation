extends Sprite2D
var lasttouched = 2
var yscroff:int = 40
# Called when the node enters the scene tree for the first time.
var lastpressed = "jibanyan"
func _ready() -> void:
	self.visible = false
	#self.position.x = get_viewport_rect().end.x - (self.scale.x / 2)
	#get_node("../Sprite2D2").position.x = 0 + (get_node("../Sprite2D2").scale.x/2)
	var cu = 0
	var du = 0 
	var tu = 0
	for i in get_parent().medals:
		#if cu == 0 && du == 4 && tu % 2 == 0 && OS.get_name().to_lower() == "android":
			#cu += 1
		
		var eh = TextureButton.new()
		if ResourceLoader.exists("res://medallium/"+i+".png"):
			eh.texture_normal = load("res://medallium/"+i+".png")
		else:
			eh.texture_normal = load("res://medallium/missing.png")
			print(i + " MISSING MEDALLIUM ICON")
		eh.ignore_texture_size = true
		eh.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
		eh.size = Vector2(60, 60)
		eh.z_index = 20
		eh.top_level = true
		eh.button_mask = MOUSE_BUTTON_MASK_LEFT | MOUSE_BUTTON_MASK_RIGHT
		eh.position.x = ((65 *cu) + 20)
		eh.position.y = 60 + (65*du)
		eh.set_meta("defy", eh.position.y)
		eh.set_meta("chr", i)
		eh.set_meta("game", get_parent().medals.get(i).get("game"))
		#eh.pressed.connect(_on_medal_pressed.bind(i))
		eh.gui_input.connect(func(event: InputEvent):
			if (event is InputEventMouseButton) and event.pressed:
				if event.button_index == MOUSE_BUTTON_LEFT:
					_on_medal_pressed(i)
				if event.button_index == MOUSE_BUTTON_RIGHT:
					inspmedal(i)
					#print("eh" + " " + str(Time.get_datetime_dict_from_system().minute) + ":" + str(Time.get_datetime_dict_from_system().second))
			if event is InputEventScreenTouch && !event.pressed:
				if lasttouched <= 0.5 && lastpressed == i:
					inspmedal(i)
					lasttouched = 2
					
				else:
					if get_parent().inspecting == false:
						lastpressed = i
						lasttouched = 0
						_on_medal_pressed(i)
					
		)	
		
		$medalcontainer.add_child(eh)
		eh.name = i
		cu+=1
		if cu == 17:
			cu = 0
			tu+=1
			#if tu % 2 == 0:
			du+=1
	if du - 8 >= 0:
		slimit = (du-8) * 65
		
	if OS.get_name().to_lower() == "android" or get_parent().debuggingandroid:
		$OptionButton.size += Vector2(40,40)
		$Label.position.y += 20
		yscroff = 40
func sortMedals(index):
	var yokais = get_parent().medals
	var emedals = $medalcontainer.get_children()
	var sortedmedals = []
	var temptribes = [0,0,0,0,0,0,0,0,0,0]
	match index:
		0:
			sortedmedals = emedals.duplicate()
		1:
			var lasttribe = "none"
			var kaiquant = 0
			var wdds = 0
			for i in ["brave", "mysterious", "tough", "charming", "heartful", "shady", "eerie", "slippery", "kaima","enma"]:
				for e in emedals:
					if yokais.get(e.get_meta("chr")).get("tribe") == i:
						sortedmedals.append(e)
						if kaiquant == 0:
							temptribes[wdds] = e
						kaiquant += 1
				wdds += 1
				kaiquant = 0
				sortedmedals.append("1space")
		2:
			sortedmedals = emedals.duplicate()
			sortedmedals.sort_custom(func(a:Object, b:Object) -> bool:
				return a.get_meta("chr") < b.get_meta("chr")
			)
		3:
			var lasttribe = "none"
			var kaiquant = 0
			var wdds = 0
			for i in ["1", "2", "b1", "3", "b2", "4", "yg", "baribareverse", "other"]:
				for e in emedals:
					if yokais.get(e.get_meta("chr")).get("game") == i:
						sortedmedals.append(e)
						if kaiquant == 0:
							temptribes[wdds] = e
						kaiquant += 1
				wdds += 1
				kaiquant = 0
				sortedmedals.append("1space")
		_:			
				sortedmedals = emedals.duplicate()
	var cu = 0
	var du = 0
	var ed = 0
	var cols = 17
	var wtribes = []
	var duoff = 0
	if index == 1:
		cols = 16
	for eh in sortedmedals:
		if str(eh) == "1space":
			if cu != 0:
				du += 1
				cu=0
				duoff += 25
			continue
		eh.position.x = ((65*cu) + 20)
		if index == 1:
			eh.position.x += 70 
		var py = 65 + (65*(du)) + duoff

		eh.position.y = py
		
		eh.set_meta("defy", py)
		cu+=1
		if cu >= cols:
			cu = 0
			du+=1
		if index == 1:
			slimit = 8 * 65
		if index == 3:
			slimit = 6 * 65
		if index == 0 or index == 2:
			slimit = 0 
	var nnm = 0
	if index == 1:
		for i in ["brave", "mysterious", "tough", "charming", "heartful", "shady", "eerie", "slippery", "kaima","enma"]:
			$tribeicons.get_node(i).position.y = (temptribes[nnm].position.y) + 30
			$tribeicons.get_node(i).set_meta("defy", (temptribes[nnm].position.y) + 30)
			print(temptribes[nnm].position.y)
			nnm+=1
	else:
		for i in $tribeicons.get_children():
			i.set_meta("defy", -300)
func _on_medal_pressed(id: String) -> void:
	get_parent().changemedal(id)
	self.visible = false
	if OS.get_name().to_lower() == "android":
		get_parent().get_node("mobileshits").togglescrolbtn(false)
		get_parent().get_node("mobileshits/slsc").position.x = 41
		get_parent().get_node("mobileshits/watchchange").position.x = 1004
		get_parent().get_node("mobileshits/watchchange2").position.x = 893

func inspmedal(yk:String)-> void:
	get_parent().inspect(yk)
	
func incompchained():
	var incomp = get_node("../incomp")
	var ehc = get_tree().create_tween().set_parallel(true)
	ehc.tween_property(incomp, "modulate:a", 1, 0.1)
	ehc.tween_property($"../Label", "modulate:a", 1, 0.1)
	$"../Label".text = "?"
	var tout = 1
	await(get_tree().create_timer(tout).timeout)
	var eehc = get_tree().create_tween().set_parallel(true)
	eehc.tween_property(incomp, "modulate:a", 0, 0.2)
	eehc.tween_property($"../Label", "modulate:a", 0, 0.2)
func incompatible(yokai, watch):
	var incomp = get_node("../incomp")
	var wtc = ""
	match watch:
		"dream":
			wtc = "Yokai Watch Dream"
		"nate":
			if get_parent().language == "es":
				wtc = "Yokai Watch original"
			else:
				wtc = "the default Yokai Watch"
				
		"modelu":
			wtc = "Yokai Watch Model U"
		"elder":
			wtc = "Yokai Watch Elder"
		"model0":
			wtc = "Yokai Watch Model Zero"
		"ysp":
			wtc = "YSP Watch"
		"ur":
			wtc = "UR Watch"
		"alien":
			wtc = "Alien Watch"
	yokai = yokai.capitalize()		
	match yokai.to_lower():
		"nyanses ii": yokai = "Nyanses II"
		"neko ii gold": yokai = "Neko II Gold"
		"wack o lantern": yokai = "Wack o' Latern"
		"hanako san": yokai = "Hanako-san"
	if yokai.to_lower() == "babblong" && randi_range(0, 100) <= 2:
		yokai = "Joe Applebrook"
	if yokai.to_lower() == "unfairy" && randi_range(0, 100) <= 2:
		yokai = "LITTLE SHIT"
	
	var ehc = get_tree().create_tween().set_parallel(true)
	ehc.tween_property(incomp, "modulate:a", 1, 0.1)
	ehc.tween_property($"../Label", "modulate:a", 1, 0.1)
	var medaltype:String = ""
	match get_parent().gmedal():
		"":
			medaltype=	"medal"
		"_dream":
			medaltype="Dream medal"
		"_c":
			medaltype="Classic medal"
		"_z":
			medaltype="Zeroshiki medal"
		"_m":
			medaltype="'Merican medal"
		"_b":
			medaltype="Buster medal"
		"_t":
			medaltype="Treasure medal"
		"_y":
			medaltype="Y medal"
		"_baribamedal":
			medaltype="Baribamedal"
		"_e":
			medaltype="Enma medal"
		_:
			medaltype="Unknown medal"
			
	match get_parent().language:
		"es":
			$"../Label".text = yokai + " no es compatible con " + wtc	
		"ptbr":
			$"../Label".text = yokai + " não é compatível com " + wtc	
		"", _:
			if ["koma knomads"].has(yokai.to_lower()):
				$"../Label".text = yokai + "' "+ medaltype + " are not compatible with " + wtc
			else:
				$"../Label".text = yokai + "'s "+ medaltype +" is not compatible with " + wtc
	var tout = 2
	match yokai.to_lower():
		"ninetail": 
			match get_parent().language:
				"es":
					$"../Label".text = yokai + " es una transformación"	
				"ptbr":
					$"../Label".text = yokai + " é uma transformação"	
				"", _:
					$"../Label".text = yokai + " is a transformation"
		"ryusuke kyubi", "jinpei jiba":
			if watch == "ysp" || watch == "ur": 
				tout = 6
				match get_parent().language:
					"es":
						$"../Label".text = yokai + " es un personaje de Y School Heroes, pero no es un Yokai. No tiene sentido invocarlo con el reloj YSP, a pesar de que él mismo lo utiliza. No obstante, es compatible con los modelos Dream y Model U, aunque no sea un yokai. "	
					"ptbr":
						$"../Label".text = yokai + " é um personagem de Y School Heroes, mas não é um Yokai. Não tem sentido o invocar com o YSP Watch, o que ele mesmo usa. No entanto é comptível com o Model U e Dream"	
					"", _:
						$"../Label".text = "i dont have "+ yokai + "'s voice to reject the medal, try with the model U or dream thank"
		"mikettio":
			$"../Label".text = "Missing sounds atm"
	if 	get_parent().gmedal() == "_chained":
		$"../Label".text = yokai + " is chained and is not summonable with " + wtc	
		tout = 3
	await(get_tree().create_timer(tout).timeout)
	var eehc = get_tree().create_tween().set_parallel(true)
	eehc.tween_property(incomp, "modulate:a", 0, 0.2)
	eehc.tween_property($"../Label", "modulate:a", 0, 0.2)
	
var scrolled = 0-yscroff
var slimit = 0
var scd = false
var scu = false
func _process(delta: float) -> void:
	if lasttouched <= 2:
		lasttouched += delta
	if Input.is_action_pressed("scrolldown") || scd:
		scrolled += delta * 500
	if Input.is_action_pressed("scrollup") || scu:
		scrolled -= delta * 500
	if scrolled <= 0-yscroff:
		scrolled = 0-yscroff
	if scrolled >= slimit-yscroff:
		scrolled = slimit-yscroff
	for e in $medalcontainer.get_children():
		e.position.y = e.get_meta("defy") - scrolled
	for e in $tribeicons.get_children():
		e.position.y = e.get_meta("defy") - scrolled

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			scrolled -= 100
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			scrolled += 100
	if Input.is_action_just_pressed("openselection"):
		self.visible = !self.visible
func _on_scrldown_button_up() -> void:
	scd = false

func _on_scrldown_button_down() -> void:
	scd = true

func _on_scrlup_button_down() -> void:
	scu = true

func _on_scrlup_button_up() -> void:
	scu = false


func _on_option_button_item_selected(index: int) -> void:
	sortMedals(index)
