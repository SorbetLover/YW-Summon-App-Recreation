extends Node3D

signal spacekey
var debuggingandroid:bool = false 
var language:String = ""
var langs = ["", "es"]
var dream_tribecolor:bool = false

var curYokai:String = "jibanyan"
var watch:int = 0
var curmedal:int = 0

var loadedmedalsquant:int = 0  				
var loadedmedals:Array = []
var allmedals:Array = []


var changingmedals:bool = false
var canrotatemedal:bool = true
var stopsettingmedalpos:bool = false
#var defaultGroundColor = [23,31,35]
#var watches = ["modelu", "dream", "nate", "ysp", "ur", "model0"]
var watches:Array = ["nate", "model0", "modelu", "dream", "ysp", "ur", "alien"]
var allmedalsuf = ["", "_z","_c", "_e", "_m", "_u", "_dream","_b", "_chained", "_t", "_y", "_baribamedal"]
var model_0_looping:bool = false
var looptribe = null

var looppos:Dictionary = {
	"charming": 0.290
}
var watchcomp:Dictionary = {
	"nate": [""],
	"model0": ["", "_c", "_z", "_b"],
	"modelu": ["", "_c", "_z","_b", "_e", "_m", "_u", "_t", "_baribamedal", "_chained"],
	"dream": ["", "_c", "_z", "_b", "_e", "_m", "_u", "_t", "_baribamedal", "_dream"],
	"ysp": ["_y"],
	"ur": ["_y"],
	"alien": ["_y"]
	
}
var medals = {
	"jibanyan": {
		"tribe": "charming",
		"compatible": ["modelu", "nate","dream","ysp","ur"],
		"game": "1",
		"bfunc": "attacker",
		"hasdream": true
	
	},
	"tomnyan": {
		"tribe": "charming",
		"compatible": ["dream"],
		"game": "3",
		"hasdream": false
		
	},
	"hovernyan": {
		"tribe": "brave",
		"bfunc": "attacker",
		"compatible": ["modelu", "dream", "model0"],
		"game": "2",
		"hasdream": true
		
	},		
	"unkaind": {
		"bfunc": "healer",
		"tribe": "kaima",
		"compatible": [ "modelu", "dream", "model0"],
		"game": "2",
		"hasdream": true
	},
	"kyubi": {
		"bfunc": "attacker",
		"tribe": "mysterious",
		"compatible": ["modelu", "dream", "nate"],
		"game": "1",
		"hasdream": true
	},
	"aristokat": {
		"tribe": "tough",
		"compatible": ["modelu","dream", "model0"],
		"flags": ["enmarelated"],
		"game": "b1",
		"hasdream": false
	},
	"alicktokat": {
		"bfunc": "boss",
		"tribe": "tough",
		"compatible": ["modelu","dream", "model0"],
		"game": "b1",
		"flags": ["enmarelated", "boss"],
		"hasdream": false
	},
	"duke doggy": {
		"tribe": "brave",
		"compatible": [ "modelu","dream", "model0"],
		"game": "b1",
		"bfunc": "boss",
		
		"flags": ["enmarelated", "boss"],
		"hasdream": false
	},
	"duke drooly": {
		"tribe": "brave",
		"game": "b1",
		"compatible": [ "modelu","dream", "model0"],
		"flags": ["enmarelated"],
		"hasdream": false
	},
	"lord enma": {
		"tribe": "enma",
		"compatible": ["modelu", "dream"],
		"game": "b1",
		"bfunc": "attacker",
		"hasdream": true
	},
	"kyubot": {
		"tribe": "tough",
		"game": "3",
		"compatible": ["modelu", "dream"],
		"hasdream": false
	},
	"venoctobot": {
		"tribe": "tough",
		"game": "3",
		"compatible": ["modelu", "dream"],
		"hasdream": false
	},	
	"ratty": {
		"tribe": "shady",
		"game": "baribareverse",
		"compatible": ["modelu", "nate", "dream"],
		"hasdream": false
	},
	"nyaruban": {
		"tribe": "charming",
		"compatible": ["modelu", "nate", "dream"],
		"game": "baribareverse",
		"hasdream": false
	},	
	"eyepo": {
		"tribe": "heartful",
		"game": "1",
		"compatible": ["modelu", "nate", "dream", "model0"],
		"hasdream": false
	},
	"nyanses ii": {
		"tribe": "heartful",
		"compatible": ["modelu", "dream"],
		"game": "3",
		"hasdream": false
	},
	"neko ii gold": {
		"tribe": "heartful",
		"compatible": ["modelu", "dream"],
		"game": "b2",
		"hasdream": false
	},
	"zomboy": {
		"tribe": "eerie",
		"compatible": ["modelu", "dream"],
		"game": "3",
		"hasdream": false
	},
	"babblong": {
		"tribe": "slippery",
		"compatible": ["nate", "modelu", "dream"],
		"bfunc": "ranger",
		"game": "1",
		"hasdream": true
	},	
	"silver lining": {
		"tribe": "tough",
		"compatible": ["modelu", "dream"],
		"game": "3",
		"hasdream": true
	},
	"little charrmer": {
		"tribe": "eerie",
		"compatible": ["modelu", "dream"],
		"game": "3",
		"hasdream": true
	},
	"deadcool": {
		"tribe": "charming",
		"compatible": ["modelu", "dream"],
		"game": "3",
		"hasdream": true
	},
	"terrorpotta": {
		"tribe": "tough",
		"bfunc": "ranger",
		"compatible": ["modelu", "dream", "model0"],
		"game": "2",
		"hasdream": false
	},
	"dracunyan": {
		"bfunc": "attacker",
		"tribe": "shady",
		"compatible": ["modelu", "dream", "model0"],
		"game": "2",
		"hasdream": true
	},
	"komasan": {
		"bfunc": "attacker",
		"tribe": "charming",
		"game": "1",
		"compatible": ["modelu", "dream", "nate"],
		"hasdream": true
	},
	"smogmella": {
		"bfunc": "attacker",
		"tribe": "mysterious",
		"compatible": ["modelu", "model0", "dream"],
		"game": "2",
		"hasdream": false
	},
	"zip unlock": {
		"tribe": "mysterious",
		"compatible": ["modelu", "dream"],
		"game": "3",
		"hasdream": false
	},
	"starry noko": {
		"bfunc": "attacker",
		"tribe": "slippery",
		"compatible": ["modelu", "dream", "model0"],
		"game": "b1",
		"hasdream": false
	},
	"whisper": {
		"bfunc": "ranger",
		"tribe": "slippery",
		"compatible": ["modelu", "dream", "model0"],
		"game": "1",
		"hasdream": false
	},

	"mimikin": {
		"tribe": "tough",
		"game": "2",
		"bfunc": "tank",
		"compatible": ["modelu", "dream", "model0"],
		"hasdream": false
	},
	"lamedian": {
		"tribe": "eerie",
		"compatible": ["modelu", "nate", "dream"],
		"bfunc": "attacker",
		"game": "1",
		"hasdream": false
	},
	"ryusuke kyubi": {
		"tribe": "mysterious",
		"compatible": ["modelu", "dream", "ysp"],
		"game": "yg",
		"hasdream": false
	},
	"ninetail": {
		"tribe": "mysterious",
		"game": "yg",
		"compatible": ["ysp", "modelu", "dream"],
		"hasdream": false
	},
	"snee": {
		"tribe": "brave",
		"game": "1",
		"bfunc": "attacker",
		"compatible": ["dream", "nate", "modelu"],
		"hasdream": true
	},
	#"rubeus j": {
		#"tribe": "charming",
		#"compatible": ["dream", "modelu", "model0"],
		#"hasdream": true
	#},
	"corptain": {
		"tribe": "brave",
		"bfunc": "tank",
		"game": "1",
		"compatible": ["dream", "modelu", "nate"],
		"hasdream": false
	},
	"blizzaria": {
		"tribe": "charming",
		"bfunc": "attacker",
		"game": "1",
		"compatible": ["dream", "modelu", "nate"],
		"hasdream": true
	},	
	"toiletta": {
		"bfunc": "attacker",
		"tribe": "eerie",
		"game": "2",
		"compatible": ["dream", "modelu", "model0"],
		"hasdream": true
	},
	"jinpei jiba": {
		"tribe": "brave",
		"game": "yg",
		"compatible": ["modelu", "dream", "ysp"],
		"hasdream": false
	},
	"kengo benimaru": {
		"tribe": "brave",
		"game": "yg",
		"compatible": ["ysp"],
		"hasdream": false
	},
	"earth walker": {
		"tribe": "brave",
		"compatible": ["ur", "modelu", "dreama"],
		"game": "yg",
		"hasdream": false
	},
	"black diamond": {
		"tribe": "kaima",
		"game": "other",
		"compatible": ["modelu", "dream"],
		"hasdream": false
	},
	"casanono": {
		"tribe": "mysterious",
		"compatible": ["modelu", "dream", "nate"],
		"bfunc": "attacker",
		"game": "1",
		"hasdream": false
	},
	"casanuva": {
		"tribe": "mysterious",
		"game": "1",
		"bfunc": "healer",
		"compatible": ["modelu", "dream", "nate"],
		"hasdream": true
	},
	"tenguriginal": {
		"tribe": "charming",
		"game": "2",
		"compatible": ["modelu", "dream", "model0"],
		"hasdream": true
	},
	"tengulightened": {
		"tribe": "charming",
		"game": "2",
		"compatible": ["modelu", "dream", "model0"],
		"hasdream": true
	},
	
	"frogetmenot": {
		"tribe": "slippery",
		"game": "3",
		"compatible": ["modelu", "dream", "model0"],
		"hasdream": false
	},
	"wack o lantern": {
		"tribe": "eerie",
		"compatible": ["modelu", "dream", "model0"],
		"game": "3",
		"hasdream": false
	},
	"gargaros": {
		"tribe": "tough",
		"compatible": ["modelu", "dream", "model0"],
		"bfunc": "attacker",
		"game": "1",
		"hasdream": true
	},
	
	"pinkipoo": {
		"tribe": "charming",
		"compatible": ["modelu", "dream", "nate"],
		"bfunc": "healer",
		"game": "1",
		"hasdream": false
	},
		
	"life-is-parfait": {
		"tribe": "charming",
		"compatible": ["modelu", "dream", "model0"],
		"game": "3",
		"hasdream": false
	},
		
	"sailornyan": {
		"tribe": "charming",
		"compatible": ["modelu", "dream", "model0"],
		"game": "2",
		"bfunc": "healer",
		"hasdream": true
	},
		
	"mooglenyan": {
		"tribe": "charming",
		"game": "3",
		"compatible": ["dream"],
		"hasdream": false
	},
		
	"chocobonyan": {
		"tribe": "charming",
		"game": "3",
		"compatible": ["dream"],
		"hasdream": false
	},
	
	"koma knomads": {
		"tribe": "charming",
		"game": "3",
		"compatible": ["dream"],
		"hasdream": false
	},
		
	"poofessor": {
		"tribe": "shady",
		"compatible": ["modelu", "dream", "nate"],
		"bfunc": "ranger",
		"game": "1",
		"hasdream": false,
		"legend": true
	},
		
	"the last nyanmurai": {
		"tribe": "brave",
		"game": "3",
		"legend": true,
		"compatible": ["modelu", "dream"],
		"hasdream": false
	},
	"untidy": {
		"tribe": "kaima",
		"compatible": ["modelu", "dream", "model0"],
		"bfunc": "ranger",
		"game": "2",
		"hasdream": true
	},
	"unpleasant": {
		"tribe": "kaima",
		"game": "2",
		"compatible": ["modelu", "dream", "model0"],
		"bfunc": "ranger",
		"hasdream": true
	},
	"unkeen": {
		"tribe": "kaima",
		"game": "2",
		"compatible": ["modelu", "dream", "model0"],
		"bfunc": "attacker",
		"hasdream": true
	},
	"unfairy": {
		"tribe": "kaima",
		"bfunc": "ranger",
		"game": "2",
		"compatible": ["modelu", "dream", "model0"],
		"hasdream": true
	},

	"pandora": {
		"tribe": "charming",
		"legend": true,
		"game": "3",
		"compatible": ["modelu", "dream"],
		"hasdream": false
	},
	"mirapo": {
		"tribe": "mysterious",
		"compatible": ["modelu", "model0", "dream", "nate"],
		"bfunc": "ranger",
		"game": "1",
		"hasdream": true
	},
	"indiana jaws": {
		"tribe": "slippery",
		"game": "3",
		"compatible": ["modelu", "dream"],
		"hasdream": false
	},
	"noko": {
		"tribe": "slippery",
		"compatible": ["modelu", "dream", "nate"],
		"game": "1",
		"bfunc": "healer",
		"hasdream": true
	},
	"espy": {
		"tribe": "mysterious",
		"compatible": ["modelu", "dream", "nate"],
		"bfunc": "attacker",
		"game": "1",
		"hasdream": false
	},
	"ulteria": {
		"tribe": "heartful",
		"compatible": ["modelu", "dream"],
		"game": "3",
		"hasdream": false
	},
	"castelius max": {
		"tribe": "tough",
		"game": "1",
		"bfunc": "tank",
		"compatible": ["modelu", "dream", "nate"],
		"hasdream": true
	},
	"grainpa": {
		"tribe": "heartful",
		"compatible": ["modelu", "dream", "nate"],
		"game": "1",
		"bfunc": "healer",
		"hasdream": false
	},
	"scritchy": {
		"tribe": "shady",
		"game": "1",
		"compatible": ["modelu", "dream", "nate"],
		"bfunc": "ranger",
		"hasdream": false
	},
	"snortlehog": {
		"game": "2",
		"tribe": "brave",
		"bfunc": "ranger",
		"compatible": ["modelu", "dream", "model0"],
		"hasdream": false
	},
	"slumberhog": {
		"tribe": "brave",
		"game": "2",
		"bfunc": "tank",
		"compatible": ["modelu", "dream", "model0"],
		"hasdream": false
	},
	"tunatic": {
		"tribe": "slippery",
		"game": "1",
		"compatible": ["modelu", "dream", "nate"],
		"bfunc": "ranger",
		"hasdream": false
	},

	"flamurice": {
	
		"game": "2",
		"tribe": "brave",
		"compatible": ["modelu", "dream", "model0"],
		"bfunc": "attacker",
		"hasdream": false
	},
	"punching baguette": {
		"tribe": "charming",
		"game": "3",
		"compatible": ["modelu", "dream"],
		"hasdream": false
	},
	"time keeler": {
		"game": "2",
		"bfunc": "tank",
	
		"tribe": "brave",
		"compatible": ["modelu", "dream", "model0"],
		"hasdream": false
	},
	"gleam": {
	
		"game": "1",
		"tribe": "brave",
		"bfunc": "attacker",
		"compatible": ["modelu", "dream", "nate"],
		"hasdream": true
	},

	"gilgaros": {
		"legend": true,
		"game": "1",
		"tribe": "tough",
		"bfunc": "tank",
		"compatible": ["modelu", "dream", "model0"],
		"hasdream": false
	},
	"zerberker": {
		"tribe": "brave",
		"game": "2",
		"bfunc": "attacker",
		"compatible": ["modelu", "dream", "nate"],
		"hasdream": false
	},

	"ultimate robonyan": {
		"game": "3",
	
		"tribe": "tough",
		"compatible": ["dream"],
		"hasdream": false
	},
	"meowpatra": {
		"game": "b2",
		"tribe": "charming",
		"compatible": ["modelu", "dream"],
		"hasdream": false
	},

	"crystal shogunyan": {
		"game": "b2",
		"tribe": "brave",
		"legend": true,
		"compatible": ["modelu", "dream", "nate"],
		"hasdream": false
	},
	"mikettio": {
		"game": "yg",
		"tribe": "brave",
		"compatible": ["modelu", "dream"],
		"hasdream": false
	},
	"insomni": {
		"tribe": "eerie",
		"game": "1",
		"compatible": ["modelu", "dream", "nate", "model0"],
		"bfunc": "ranger",
		"hasdream": false
	},
	"bluepon": {
		"tribe": "charming",
		"game": "yg",
		"compatible": ["modelu", "dream", "ysp", "ur"],
	},
	"fubuki himekawa": {
		"tribe": "mysterious",
		"game": "yg"		
	},
	"ranto kirigakure": {
		"tribe": "shady",
		"game": "yg"		
	},
	"chiaki hebiyama": {
		"tribe": "slippery",
		"game": "yg"		
	},
	"emma daiouji": {
		"tribe": "enma",
		"game": "yg"		
	},
	"natsuki enra": {
		"tribe": "mysterious",
		"game": "yg"		
	},
	"hanako san": {
		"tribe": "eerie",
		"game": "yg"		
	},
	"nayu kuruhoshi": {
		"tribe": "mysterious",
		"game": "yg"		
	},
	"dorian electra": {
		"tribe": "shady",
		"game": "other"		
	},
	"melanie martinez": {
		"tribe": "charming",
		"game": "other"		
	},
	"underscores": {
		"tribe": "charming",
		"game": "other"
	}
}
var inspecting = false

var timg1
var timg2
var preloads = []
var doesnthaveavoice = ["ratty", "nyaruban", "kengo benimaru", "mikettio"]
func _init() -> void:
	curYokai = "jibanyan"
	for i in range(0, watches.size()):
		var eh = "res://watches/"+watches[i]+".glb"
		preloads.append(load(eh))
	var me = 0
	for i in allmedalsuf:
		var invali:bool = false
		var mesh = load("res://medals/medal.obj")  
		var medal = MeshInstance3D.new()
		medal.mesh = mesh
			
		var mat = StandardMaterial3D.new()
		if ResourceLoader.exists("res://medals/" + curYokai + "/" + curYokai + i + ".png"):
			mat.albedo_texture = load("res://medals/" + curYokai + "/" + curYokai + i + ".png")
			medal.set_meta("works", true)
			loadedmedalsquant += 1
			loadedmedals.append(medal)
		else:
			invali = true
			mat.albedo_texture = load("res://medals/2placeholder/none.png")
			medal.set_meta("works", false)
		#for i in mesh.get_surface_count():
			#medal.set_surface_override_material(i, mat)
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		medal.material_override = mat
		medal.set_meta("rotated", false)
		
		add_child(medal)
		medal.position = Vector3(0 + me, 0.55, 1)
		medal.scale = Vector3(0.105, 0.105, 0.105)
		medal.rotation = Vector3(0, deg_to_rad(-90), deg_to_rad(90))
		medal.name = "medal"+i
		medal.set_meta("type", i)
		allmedals.append(medal)
		me+=1
		if invali:
			medal.position.z = 10
	
	#var ywatch = load("res://watches/" + watches[watch] + ".glb").instantiate()
	var ywatch = preloads[0].instantiate()
	ywatch.name = "ywatch"
	add_child(ywatch)
	if watches[watch] == "nate":
		$ywatch/AnimationPlayer.play("open")
	var timg1 = Sprite3D.new()
	timg1.texture = load("res://tribes/brave.png")
	timg1.position.y = 1
	#timg1.position.x = 0.05
	#timg1.position.z = -0.1
	timg1.scale = Vector3(0.4,0.4,0.4)
	timg1.rotation = Vector3(deg_to_rad(-90),deg_to_rad(0),deg_to_rad(0))
	var timg2 = Sprite3D.new()
	timg2.rotation = timg1.rotation
	timg2.scale = timg1.scale + Vector3(0.05,0.05,0.05)
	timg2.modulate.a = 0.75
	timg2.texture = timg1.texture
	timg2.position = timg1.position
	timg2.position.y = timg1.position.y - 0.02
	add_child(timg2)
	add_child(timg1)
	timg1.name = "timg1"
	timg2.name = "timg2"

	timg1.modulate.a = 0;
	timg2.modulate.a = 0;
	calcmedalx(false)
func _ready() -> void:
	#$WorldEnvironment.environment.sky.sky_material.ground_bottom_color = Color(defaultGroundColor[0]/255.0,defaultGroundColor[1]/255.0,defaultGroundColor[2]/255.0)
	#$WorldEnvironment.environment.sky.sky_material.ground_bottom_color.g = defaultGroundColor[1]
	#$WorldEnvironment.environment.sky.sky_material.ground_bottom_color.b = defaultGroundColor[2]
	pass
var putted = false
func _input(event: InputEvent) -> void:
	if inspecting == true:
		return
	if Input.is_action_just_pressed("space") and putted == false:
		if changingmedals:
			return
		if loadedmedals[curmedal].get_meta("works") == false:
			return
		putted = true
		startsequence(loadedmedals[curmedal])
	if Input.is_action_just_pressed("space") and putted == true:
		spacekey.emit()	
	
func startsequence(lemedal):
	if changingmedals:
		return
	if lemedal.get_meta("works") == false:
		return
	if curYokai == null:
		return
	putted = true
	if watches[watch] == "alien":
		alienstartsequence(lemedal)
		return;
	var ass = get_tree().create_tween()
	ass.tween_property(lemedal, "position", Vector3(0, 0.55,0.15),0.1)
	ass.tween_callback(sequence)
	for i in loadedmedals:
		if i != lemedal:
			get_tree().create_tween().tween_property(i, "position:z", 2.5, 0.25)
func alienstartsequence(lemedal):
	$ywatch/AnimationPlayer.play("open")
	await get_tree().create_timer(0.5).timeout
	
	var ass = get_tree().create_tween()
	ass.tween_property(lemedal, "position", Vector3(0, 0.9, 0.15),0.1)
	ass.tween_callback(sequence)
	for i in loadedmedals:
		if i != lemedal:
			get_tree().create_tween().tween_property(i, "position:z", 2.5, 0.25)
	
func calcmedalx(upd:bool = true):
	var me = 0 - curmedal
	for i in loadedmedals:
		if i.get_meta("works") == true:
			i.position.x = 0 + me
		
		me+=1
	if upd:
		$debuginfo.updateinfos()
func calccurmedal(side: bool) -> void:
	#var www:int = 0
	#for i in loadedmedals:
		#if i.get_meta("works") == true:
			#www+=1
	
	#if curmedal > www-1:
		#curmedal = www-1
	if curmedal <= 0:
		curmedal = 0
	#elif side == false && curmedal
func _unhandled_input(event: InputEvent) -> void:
	if inspecting == true:
		return
	if event.is_action_pressed("swapwatch") and not event.is_echo() and not putted and not changingmedals:
		watch = (watch + 1) % watches.size()
		swapwatch()
		get_viewport().set_input_as_handled()
	if event.is_action_pressed("swapwatchback") and not event.is_echo() and not putted and not changingmedals:
		watch = (watch - 1) % watches.size()
		swapwatch()
		get_viewport().set_input_as_handled()
	if event.is_action_pressed("togglemedalselect") and not event.is_echo() and not putted:
		changingmedals = !changingmedals
		print("togglemedalselect")
	if event.is_action_pressed("changemedalL") and not event.is_echo() and not putted and changingmedals and not inspecting:
		curmedal -=1
		#if loadedmedals[curmedal].get_meta("works") == false:
			#curmedal -=1
		if curmedal < 0:
			curmedal = 0
		#while loadedmedals[curmedal].get_meta("works") == false:
			#curmedal -= 1
			#if curmedal > loadedmedalsquant-1:
				#curmedal = 0
			#if loadedmedals[curmedal].get_meta("works") == true or curmedal < loadedmedalsquant-1:
				#break
		calccurmedal(true)
		calcmedalx()
	if event.is_action_pressed("changemedalR") and not event.is_echo() and not putted and changingmedals and not inspecting:
		curmedal +=1
		if curmedal > loadedmedals.size()-1:
			curmedal = loadedmedals.size()-1
		#while loadedmedals[curmedal].get_meta("works") == false:
			#curmedal -= 1
			#if curmedal <= 0:
				#curmedal = loadedmedalsquant-1
			#if loadedmedals[curmedal].get_meta("works") == true or curmedal < 0:
				#break 
		calccurmedal(true)
		calcmedalx()
	
	#if curmedal == 0 && loadedmedals[0].get_meta("works") == false:
		#curmedal = 1
	#if curmedal > loadedmedals.size()-1:
		#curmedal = loadedmedals.size()-1
		calcmedalx()
		
		
		
	if curmedal < 0:
		curmedal = 0
		calcmedalx()
	if event.is_action_pressed("scrollup") and not event.is_echo() and not putted and changingmedals and not inspecting and canrotatemedal:
		#loadedmedals[curmedal]
		#canrotatemedal = false
		
		if loadedmedals[curmedal].get_meta("rotated") == false: 
			loadedmedals[curmedal].set_meta("rotated", true)
			var bbb = get_tree().create_tween()
			bbb.tween_property(loadedmedals[curmedal], "rotation_degrees:z", -90, 0.2)
			bbb.tween_callback(func():
				loadedmedals[curmedal].rotation.z = deg_to_rad(-90)
			)
		else:
			loadedmedals[curmedal].set_meta("rotated", false)
			var bbb = get_tree().create_tween()
			bbb.tween_property(loadedmedals[curmedal], "rotation_degrees:z", -90-180, 0.2)
			bbb.tween_callback(func():
				loadedmedals[curmedal].rotation.z = deg_to_rad(90)
			)
			
		var jgg = func():
			await(get_tree().create_timer(0.25).timeout)
			canrotatemedal = true
		jgg.call()
	if event.is_action_pressed("changelang") and not event.is_echo():
		print("eee")
		var clanguage = langs.find(language)
		clanguage = (clanguage + 1) % langs.size()
		language = langs[clanguage]
		$debuginfo.updateinfos()
			
	if event.is_action_pressed("debug1") and not event.is_echo():
		dream_tribecolor = !dream_tribecolor
		$debuginfo.updateinfos()

func getyokai():
	return medals.get(curYokai, "jibanyan")
func swapwatch():
	if inspecting == true:
		return
	print("swapwatch")
	if not putted:
		if has_node("ywatch"): 
			var med = $ywatch
			remove_child(med)
			med.free()
		
		var ywatch = preloads[watch].instantiate()
		ywatch.name = "ywatch"
		
		add_child(ywatch)

			
		if watches[watch] == "model0":
			$ywatch.scale = Vector3(0.05,0.05,0.05)
			$ywatch.position.y += 0.025
		if watches[watch] == "nate":
			$ywatch/AnimationPlayer.play("open")
		if !watches[watch] == "dream":
			#$dreamlights.toggle(true)
		#else:
			$dreamlights.toggle(false)
	$debuginfo.updateinfos()

	
func changemedal(id, dream = false):
	if inspecting == true:
		return
	if !putted:
		loadedmedals.clear()
		loadedmedalsquant = 0
		curYokai = id
		print(curYokai, "change")
		var ww = ""
		for i in allmedals:
			if ResourceLoader.exists("res://medals/" + curYokai + "/" + curYokai + i.get_meta("type") + ".png"):
				i.material_override.albedo_texture = load("res://medals/" + curYokai + "/" + curYokai + i.get_meta("type") + ".png")	
				i.set_meta("works", true)
				loadedmedalsquant +=1
				loadedmedals.append(i)
			else:
				i.position.z = 10
				i.material_override.albedo_texture = load("res://medals/2placeholder/none.png")	
				i.set_meta("works", false)
	curmedal = 0
	#if curmedal == 0 && allmedals[0].get_meta("works") == false:
		#curmedal = 1
	
	calccurmedal(true)
	calcmedalx()
	if !putted && loadedmedals != null:
		$debuginfo.updateinfos()		

func tribething(stribe, type = 0):
	var tribe = stribe
	if tribe == "legend":
		tribe = getyokai().get("tribe", "charming")
	match type:
		0:
			await(get_tree().create_timer(0.15).timeout)
			$timg1.scale = Vector3(0.7,0.7,0.7)
			$timg1.rotation = Vector3(deg_to_rad(-90),deg_to_rad(0),deg_to_rad(0))
			$timg2.rotation = $timg1.rotation
			$timg2.scale = $timg1.scale + Vector3(0.1,0.1,0.1)
			$timg1.texture = load("res://tribes/"+tribe+".png")
			$timg2.texture = load("res://tribes/"+tribe+".png")
			$timg1.modulate.a = 1;
			$timg2.modulate.a = 0.35;
			var uhh = get_tree().create_tween().set_parallel(true)
			var uhh2 = get_tree().create_tween().set_parallel(true)
			uhh.tween_property($timg1, "scale", Vector3(1.1,1.1,1.1), 1.9)
			uhh2.tween_property($timg2, "scale", Vector3(1.3,1.3,1.3), 1.9)
			await(get_tree().create_timer(0.5).timeout)
			var uhhw = get_tree().create_tween().set_parallel(true)
			var uhhw2 = get_tree().create_tween().set_parallel(true)
			uhhw.tween_property($timg1, "modulate:a", 0, 0.7).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
			uhhw2.tween_property($timg2, "modulate:a", 0, 0.5 ).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
			
			
		1:
			await(get_tree().create_timer(0.15).timeout)
			$timg1.scale = Vector3(0.9,0.9,0.9)
			$timg1.rotation = Vector3(deg_to_rad(-90),deg_to_rad(0),deg_to_rad(0))
			$timg2.rotation = $timg1.rotation
			$timg2.scale = $timg1.scale + Vector3(0.2,0.2,0.2)
			$timg1.texture = load("res://tribes/"+tribe+".png")
			$timg2.texture = load("res://tribes/"+tribe+".png")
			$timg1.modulate.a = 0.75;
			$timg2.modulate.a = 0.35;
			var uhh = get_tree().create_tween().set_parallel(true)
			var uhh2 = get_tree().create_tween().set_parallel(true)
			uhh.tween_property($timg1, "scale", Vector3(1.2,1.2,1.2), 1*0.75)
			uhh2.tween_property($timg2, "scale", Vector3(2.1,2.1,2.1), 1*0.75)
			await(get_tree().create_timer(0.5).timeout)
			var uhhw = get_tree().create_tween().set_parallel(true)
			var uhhw2 = get_tree().create_tween().set_parallel(true)
			uhhw.tween_property($timg1, "modulate:a", 0, 0.75*0.75).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
			uhhw2.tween_property($timg2, "modulate:a", 0, 0.75*0.75).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	

func endsequence(lemedal):
	for i in loadedmedals:
		if i != lemedal:
			get_tree().create_tween().tween_property(i, "position:z", 1, 0.25)
	await(get_tree().create_timer(0.5).timeout)
	stopsettingmedalpos = false
	
	
func gmedal():
	return loadedmedals[curmedal].get_meta("type")
	
### summon sequence check
func sequence():
	$other.volume_db = 0
	$AudioStreamPlayer2D.volume_db = 0
	$tribesong.volume_db = 0
	$yokainame.volume_db = 0
	stopsettingmedalpos = true
	if curYokai == null:	
		return
	if inspecting || changingmedals:
		return
	var lemedal = loadedmedals[curmedal]
	print(curmedal)
	print(curYokai)
	print(watches[watch ])
	var wat = watches[watch]
	if lemedal.get_meta("works") == false:
		return
	if lemedal.get_meta("rotated") == true:
		wrongway(lemedal)
		return
	if  Input.is_key_pressed(KEY_SHIFT) or $Sprite2D/CheckBox.button_pressed				:	
		if wat == "nate" && (getyokai().get("tribe") == "enma" or getyokai().get("tribe") == "kaima"):
			incompatible(lemedal)
			return
		elif wat == "model0" && getyokai().get("tribe")  == "enma":
			incompatible(lemedal)
			return
		else:			
			sequencef(lemedal)
			return
	if  Input.is_key_pressed(KEY_APOSTROPHE):	
		incompatible(lemedal)
		return
	#if not medals.get(curYokai).get("compatible").has(wat):
	if not watchcomp.get(watches[watch]).has(gmedal()):
		if not watches[watch] == "" && not gmedal() == "":
			incompatible(lemedal)
			return
	if wat == "ysp" or wat == "ur" or wat == "alien":
		if gmedal() == "_y":
			sequencef(lemedal)
			return
		else:
			print("asdjdjdjdjdjdj")
			incompatible(lemedal)
			return
	if watches[watch] == "dream":
		sequencef(lemedal)
		return
	if wat == "modelu":
		if gmedal() == "_chained":
			sequencechained(lemedal)
			return
		if gmedal() == "_dream" or not watchcomp.get("modelu").has(gmedal()):
			incompatible(lemedal)
		else:
			sequencef(lemedal)
			return
	if wat == "nate":
		#if medals.get(curYokai).get("compatible").has(watches[watch]):
		if watchcomp.get("nate").has(gmedal()) :
			if getyokai().get("tribe") == "enma" or getyokai().get("tribe") == "kaima":
				incompatible(lemedal)
				return 
			sequencef(lemedal)
			return
		else:
			incompatible(lemedal)
			return

	if wat == "model0" && ["_z", "_c", ""].has(gmedal()):
		sequencef(lemedal)
		return
	incompatible(lemedal)
	print("medal compatibility failed")
func wrongway(lemedal):	
	print("WRONGWAY")
	if watches[watch] == "alien":
		var ass = get_tree().create_tween()
		ass.tween_property(lemedal, "position", Vector3(0,0.9,0), 0.10)
		ass.tween_callback(func():
			var ass2 = get_tree().create_tween()
			ass2.tween_property(lemedal, "position", Vector3(0,0.7,0), 0.10)

		)
	else:
		var ass = get_tree().create_tween()
		ass.tween_property(lemedal, "position", Vector3(0,0.55,0), 0.20).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
	if watches[watch] == "ysp":
		$other.stream = load("sounds/medal_insert.ogg")
		$other.play()
		await get_tree().create_timer(0.5).timeout
		
		$AudioStreamPlayer2D.stream = load("sounds/incompatible_ysp.ogg");
		$AudioStreamPlayer2D.play(); 
		await get_tree().create_timer(1.5).timeout
	elif watches[watch] == "ur":
		$other.stream = load("sounds/medal_insert.ogg")
		$other.play()
		await get_tree().create_timer(0.5).timeout
		
		$AudioStreamPlayer2D.stream = load("sounds/incompatible_ur.ogg");
		$AudioStreamPlayer2D.play(); 
		await get_tree().create_timer(1.5).timeout
	else:
		match watches[watch]:
			"model0":
				$AudioStreamPlayer2D.stream = load("sounds/model0/insert.ogg");
				$AudioStreamPlayer2D.play(); 
				await get_tree().create_timer(1).timeout
			"dream":
				$AudioStreamPlayer2D.stream = load("sounds/dream/insert.ogg");
				$AudioStreamPlayer2D.play(); 
				await get_tree().create_timer(1.5).timeout
			_:
				$AudioStreamPlayer2D.stream = load("sounds/medal_insert.ogg");
				$AudioStreamPlayer2D.play(); 
				await get_tree().create_timer(1.5).timeout
	match watches[watch]:
		"dream":
			$other.stream = load("sounds/wrong_dream.ogg");
			$other.play()
			await get_tree().create_timer(3).timeout
		"model0":
			$other.stream = load("sounds/wrong_model0.ogg");
			$other.play()
			await get_tree().create_timer(2).timeout
			
		"nate":
			$other.stream = load("sounds/wrong_nate.ogg");
			$other.play()
			await get_tree().create_timer(1).timeout
			
		_:
			$other.stream = load("sounds/wrong_nate.ogg");
			$other.play()
			await get_tree().create_timer(1).timeout
	if watches[watch] == "alien":
		var ass = get_tree().create_tween()
		ass.tween_property(lemedal, "position", Vector3(0,0.9,0), 0.20)
		$ywatch/AnimationPlayer.play("close")
		ass.tween_callback(func():
			var wass = get_tree().create_tween()
			wass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.10)
			wass.tween_callback(func():
				putted = false
				stopsettingmedalpos = false
			)
		)
	else:
		var wass = get_tree().create_tween()
		wass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.20)
		wass.tween_callback(func():
			putted = false
			stopsettingmedalpos = false
		
		)

			
func incompatible(lemedal):
	putted = true
	if watches[watch] == "alien":
		var ass = get_tree().create_tween()
		ass.tween_property(lemedal, "position", Vector3(0,0.7,0), 0.20).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
	
	else:
		var ass = get_tree().create_tween()
		ass.tween_property(lemedal, "position", Vector3(0,0.55,0), 0.20).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
	if watches[watch] == "model0":
		$AudioStreamPlayer2D.stream = load("sounds/model0/insert.ogg");
		$AudioStreamPlayer2D.play(); 
		await get_tree().create_timer(1).timeout
	elif watches[watch] == "modelu":
		$AudioStreamPlayer2D.stream = load("sounds/modelu/insert.ogg");
		$AudioStreamPlayer2D.play(); 
		await get_tree().create_timer(1.5).timeout
	elif watches[watch] == "dream":
		$AudioStreamPlayer2D.stream = load("sounds/dream/insert.ogg");
		$AudioStreamPlayer2D.play(); 
		await get_tree().create_timer(1.5).timeout
	elif watches[watch] == "ysp":
		$other.stream = load("sounds/medal_insert.ogg")
		$other.play()
		await get_tree().create_timer(0.5).timeout
		
		$AudioStreamPlayer2D.stream = load("sounds/incompatible_ysp.ogg");
		$AudioStreamPlayer2D.play(); 
		await get_tree().create_timer(1.5).timeout
	elif watches[watch] == "ur":
		$other.stream = load("sounds/medal_insert.ogg")
		$other.play()
		await get_tree().create_timer(0.5).timeout
		
		$AudioStreamPlayer2D.stream = load("sounds/incompatible_ur.ogg");
		$AudioStreamPlayer2D.play(); 
		await get_tree().create_timer(1.5).timeout

	else:
		$AudioStreamPlayer2D.stream = load("sounds/medal_insert.ogg");
		$AudioStreamPlayer2D.play(); 
		await get_tree().create_timer(1.5).timeout
		
	match watches[watch]:
		"dream":
			$other.stream = load("sounds/incompatible_dream.ogg");
		"modelu":
			$other.stream = load("sounds/incompatible_modelu.ogg");
		"model0":
			$other.stream = load("sounds/incompatible_model0.ogg");
		_:
			$other.stream = load("sounds/incompatible.ogg");
			
	#$AudioStreamPlayer2D.stream = load("sounds/incompatible.ogg");
	$other.play(); 
	await get_tree().create_timer($other.stream.get_length() - 2).timeout
	$Sprite2D.incompatible(curYokai, watches[watch])
	await get_tree().create_timer(0.6).timeout
	if watches[watch] == "alien":
		var ass = get_tree().create_tween()
		ass.tween_property(lemedal, "position", Vector3(0,0.9,0), 0.20)
		ass.tween_callback(func():
			$ywatch/AnimationPlayer.play("close")
			var wass = get_tree().create_tween()
			wass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.10)
			wass.tween_callback(func():
				putted = false
				stopsettingmedalpos = false
			)
		)
	else:
		var sass = get_tree().create_tween()
		sass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.20)
		sass.tween_callback(func():
			putted = false
			stopsettingmedalpos = false
			#if watches[watch] == "alien":
				#$ywatch/AnimationPlayer.play("close")
			#changingmedals = false
		)
func sequencef(lemedal):
	if inspecting == true:
		return
	putted = true
	print(curYokai, " sequence ", watches[watch])
	$AudioStreamPlayer2D.volume_db = 0
	$AudioStreamPlayer2D.stream = null
	var song = medals.get(curYokai).get("tribe")
	if medals.get(curYokai).get("legend", false) == true:
		song = "legend"
	if true:
		if watches[watch] == "modelu":
			await get_tree().create_timer(0.17).timeout
			var ass = get_tree().create_tween()
			ass.tween_property(lemedal, "position", Vector3(0,0.55,0), 0.20).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
			ass.tween_callback(func():
				$Ubg.anim(true)
			)
			$tribesong.stream = load("sounds/"+watches[watch] +"/"+song+".ogg");
			$tribesong.play(); 
			await get_tree().create_timer(1.2).timeout
			$modelulight.anim(true, 4 - 1.2, $tribesong.stream.get_length() - 4)
			var edd = get_tree().create_tween()
			edd.tween_property($Camera3D, "position", $Camera3D.position + Vector3(0,1,0), 3)
			var t = 2
			match song:
				"charming": t = 13
				"heartful": t = $tribesong.stream.get_length() - 1
				"kaima": t = 16
				"mysterious": t = 11
				"brave": t = 11
				"enma": t = $tribesong.stream.get_length() - 1
				"tough": t = $tribesong.stream.get_length() - 1.7
				"eerie": t = $tribesong.stream.get_length() - 1.7
				"slippery": t=  $tribesong.stream.get_length() -1.5
				"shady": t=  $tribesong.stream.get_length() -1.5
				"legend": t=  $tribesong.stream.get_length() -2.5
				
				_: t=  $tribesong.stream.get_length()
			await get_tree().create_timer(t).timeout
			
			var ynl:float = 0.1
			if ResourceLoader.exists("res://sounds/yokai/"+curYokai+".ogg"):
				$yokainame.stream = load("res://sounds/yokai/"+curYokai+".ogg");
				$yokainame.play(); 
				$yokainame.volume_db = 7
				ynl = $yokainame.stream.get_length()
			await get_tree().create_timer(ynl).timeout	
				
			if lemedal.get_meta("type") == "_b" && getyokai().get("bfunc") != "boss":
				$AudioStreamPlayer2D.stream = load("res://sounds/modelu/blasters/"+getyokai().get("bfunc")+".ogg");
				ynl = $AudioStreamPlayer2D.stream.get_length() - 1
				$AudioStreamPlayer2D.play()
				
			if medals.get(curYokai).get("tribe") == "enma" || ["aristokat", "duke doggy", "zazel", "zazelmare", "alicktokat", "duke drooly"].has(curYokai):
				$other.stream = load("res://sounds/modelu/enmafinal.ogg");
				$other.play(); 
				$other.volume_db = 0
			else:
				$other.volume_db = 0
				if song == "legend":
					$other.stream = load("res://sounds/modelu/UAppearLegendary.ogg");
				else:
					$other.stream = load("res://sounds/show.ogg");
					
				$other.play(); 
			await get_tree().create_timer($other.stream.get_length() + 1).timeout
				
			$yokainame.volume_db = 7


			$Ubg.anim(false)

			#### MODELUSUMMON
			var sass = get_tree().create_tween()
			$modelulight.anim(false, 0,0)
			sass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.20)
			sass.tween_property($Camera3D, "position", Vector3(0, 2.87, 0), 0.2)
			sass.tween_callback(func():
				putted = false		
				endsequence(lemedal)
			)
			
			
			
		elif watches[watch] == "nate":
			var lang = language+"/"
			if lang == "ptbr/":
				lang = ""
			await get_tree().create_timer(1).timeout
			tribething(song)
			$tribesong.stream = load("sounds/"+watches[watch]+"/"+lang+song+".ogg");
			$tribesong.volume_db = 0
			$tribesong.play(); 
			#if song == "legend":
				#await get_tree().create_timer(1).timeout
			var ass = get_tree().create_tween()
			ass.tween_property(lemedal, "position", Vector3(0,0.55,0), 0.20).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
			ass.tween_callback(func():
				$Ubg.anim(true)
			)
			var hh = func():
				var ej = 2
				#match song:
					#"charming": t = 0
					#"brave": t = 2.5
					#"mysterious": t = 2.6
					#"heartful": t = 1.5
					#"eerie": t = -0.25
					#"brave": t = -0.5
					#"legendary": t = 2
				await get_tree().create_timer(2.25).timeout
				$spiral.anim(0)
			hh.call()
			await get_tree().create_timer(1.2).timeout
			var edd = get_tree().create_tween()
			edd.tween_property($Camera3D, "position", $Camera3D.position + Vector3(0,1,0), 3)
			var t = 2
			match song:
				"charming": t = 0
				"brave": t = 1
				"mysterious": t = 1
				"heartful": t = 1.5
				"eerie": t = -0.25
				"brave": t = -0.5
				"legendary": t = 2
			await get_tree().create_timer($tribesong.stream.get_length() - 0.5 - t).timeout
			if ResourceLoader.exists("res://sounds/yokai/"+curYokai+".ogg"):
				$yokainame.stream = load("res://sounds/yokai/"+curYokai+".ogg");
				$yokainame.play(); 
				$yokainame.volume_db = 7
				await get_tree().create_timer($yokainame.stream.get_length()).timeout	
			$yokainame.volume_db = 0
			var sass = get_tree().create_tween()
			sass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.20)
			sass.tween_property($Camera3D, "position", Vector3(0, 2.87, 0), 0.2)
			putted = false		
			endsequence(lemedal)
			$spiral.stop()
			$Ubg.anim(false)
			
		elif watches[watch] == "dream":
			var randline:String = str(randi_range(1,7))
			### DREAMSUMMON
			#if loadedmedals[curmedal].get_meta("type")
			if ResourceLoader.exists("res://sounds/yokai/"+curYokai+".ogg"):
				$yokainame.stream = load("res://sounds/yokai/"+curYokai+".ogg");

			var ass = get_tree().create_tween()
			ass.tween_property(lemedal, "position", Vector3(0,0.55,0), 0.20).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
			$AudioStreamPlayer2D.stream = load("sounds/"+watches[watch]+"/"+song+"_time.ogg");
			$dreamlights.sequence(-1)
			$AudioStreamPlayer2D.play(); 

			await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()).timeout
			#$AudioStreamPlayer2D.stream = load("res://sounds/dream/roulette.ogg");
			$AudioStreamPlayer2D.stream = load("res://sounds/dream/roulette/"+randline+".ogg");
			$AudioStreamPlayer2D.play(); 
			await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length() - 1).timeout
			$AudioStreamPlayer2D.stream = load("sounds/"+watches[watch]+"/"+song+".ogg");
			$AudioStreamPlayer2D.play(); 
			var dg = 0
			match song:
				"legend": dg = 2			
			$dreamlights.songlen = $AudioStreamPlayer2D.stream.get_length() - dg
			$dreamlights.sequence(1)
			
			#await get_tree().create_timer(1.2).timeout
			var edd = get_tree().create_tween()
			edd.tween_property($Camera3D, "position", $Camera3D.position + Vector3(0,1,0), $AudioStreamPlayer2D.stream.get_length()-1)
			#var t = 5
			#match song:
				#"charming": t = 10
				#"brave": t = 9
				#"kaima": t = 12
				##"legend": t = $AudioStreamPlayer2D.stream.get_length() - 9
				
			var bunda = func():
				await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length() -1.8).timeout
				$dreamlights.sequence(2)
			bunda.call()
			var bfb = 0
			match song:
				"legend": 
					bfb = 1
			await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length() - bfb).timeout
			#await proceeddream
			edd = get_tree().create_tween()
			edd.tween_property($Camera3D, "position", Vector3(0,3,0), 0.25)
			
			$dreamlights.tbt = 1.5
			var uh = 10
			if $dreamlights.won == true:
				#$AudioStreamPlayer2D.stream = load("res://sounds/dream/roulettewin.ogg");
				$AudioStreamPlayer2D.stream = load("res://sounds/dream/wins/"+randline+".ogg");
				
				var ar = func():
					await get_tree().create_timer(3).timeout
					$dreamlights.sequence(0)
				ar.call()
			else:
				$AudioStreamPlayer2D.stream = load("res://sounds/dream/loses/"+randline+".ogg");
				var ar = func():
					await get_tree().create_timer(3).timeout
					$dreamlights.sequence(3)
				ar.call()
			$AudioStreamPlayer2D.play(); 
			
			await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()).timeout	
			
			if ResourceLoader.exists("res://sounds/yokai/"+curYokai+".ogg"):
				$yokainame.play(); 
				$yokainame.volume_db = 7
				await get_tree().create_timer($yokainame.stream.get_length()).timeout	
			#$AudioStreamPlayer2D.stream = load("res://sounds/dream/finish.ogg");
			if $dreamlights.won == true:
				$AudioStreamPlayer2D.stream = load("res://sounds/dream/winend.ogg");
			else:
				$AudioStreamPlayer2D.stream = load("res://sounds/dream/loseend.ogg");
				
			$AudioStreamPlayer2D.volume_db = 0
			$AudioStreamPlayer2D.play(); 
			await get_tree().create_timer(1).timeout	
			
			var sass = get_tree().create_tween()
			sass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.20)
			sass.tween_property($Camera3D, "position", Vector3(0, 2.87, 0), 0.2)
			endsequence(lemedal)
			putted = false		
		elif watches[watch] == "ysp":
			print(curYokai)
			match curYokai:

				"ninetail":
					$AudioStreamPlayer2D.volume_db = 2
					
					$other.stream = load("res://sounds/medal_insert.ogg");
					$other.play(); 
					#await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()).timeout	
					await get_tree().create_timer(0.5).timeout	

					$AudioStreamPlayer2D.stream = load("sounds/ysp/ninetail/ninetail_start.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()).timeout	
					$AudioStreamPlayer2D.stream = load("sounds/ysp/ninetail/ninetail_standby.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer(0.1).timeout	
					
					await spacekey
					$ywatch/AnimationPlayer.play("spin")
					await get_tree().create_timer(0.2).timeout	
					
					$AudioStreamPlayer2D.stop(); 
					$AudioStreamPlayer2D.stream = load("sounds/ysp/ninetail/ninetail_finish.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length() -0.2).timeout	
					$ywatch/AnimationPlayer.play("reset")
					$AudioStreamPlayer2D.volume_db = 0
					
					var ass = get_tree().create_tween()
					ass.tween_property(lemedal, "position:z", -2,0.15)
					ass.tween_callback(func():
						lemedal.position.z = 2
						var ass2 = get_tree().create_tween()
						ass2.tween_property(lemedal, "position", Vector3(0, 0.55, 1),0.3).set_trans(Tween.TRANS_CUBIC)
						ass2.tween_callback(func(): 
							putted = false
							endsequence(lemedal)
						
						)
					)
				"kengo benimaru":
					$AudioStreamPlayer2D.volume_db = 5
					
					$other.stream = load("res://sounds/medal_insert.ogg");
					$other.play(); 
					#await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()).timeout	
					await get_tree().create_timer(0.5).timeout	

					$AudioStreamPlayer2D.stream = load("sounds/ysp/kengo benimaru/start.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()).timeout	
					$AudioStreamPlayer2D.stream = load("res://sounds/ysp/kengo benimaru/standby.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer(0.1).timeout	
					
					await spacekey
					$ywatch/AnimationPlayer.play("spin")
					await get_tree().create_timer(0.2).timeout	
					
					$AudioStreamPlayer2D.stop(); 
					$AudioStreamPlayer2D.stream = load("res://sounds/ysp/kengo benimaru/finish.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length() -0.2).timeout	
					$ywatch/AnimationPlayer.play("reset")
					$AudioStreamPlayer2D.volume_db = 0
					
					var ass = get_tree().create_tween()
					ass.tween_property(lemedal, "position:z", -2,0.15)
					ass.tween_callback(func():
						lemedal.position.z = 2
						var ass2 = get_tree().create_tween()
						ass2.tween_property(lemedal, "position", Vector3(0, 0.55, 1),0.3).set_trans(Tween.TRANS_CUBIC)
						ass2.tween_callback(func():
							endsequence(lemedal)
							putted = false
						)
					)
				#"jinpei jiba", "ryusuke kyubi":
				_:
					$other.stream = load("sounds/medal_insert.ogg")
					$other.play()
					await get_tree().create_timer(0.5).timeout
					
					$AudioStreamPlayer2D.stream = load("sounds/ysp/insert.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer(1.75).timeout
					if ResourceLoader.exists("res://sounds/yokai/"+curYokai+".ogg"):
						$yokainame.stream = load("res://sounds/yokai/"+curYokai+".ogg");
						$yokainame.play(); 
						$yokainame.volume_db = 7
						await get_tree().create_timer($yokainame.stream.get_length()).timeout	
					var ass = get_tree().create_tween()
					ass.tween_property(lemedal, "position:z", -2,0.15)
					ass.tween_callback(func():
						lemedal.position.z = 2
						var ass2 = get_tree().create_tween()
						ass2.tween_property(lemedal, "position", Vector3(0, 0.55, 1),0.3).set_trans(Tween.TRANS_CUBIC)
						ass2.tween_callback(func():
							endsequence(lemedal)
							putted = false
						)
					)
		elif watches[watch] == "ur":
			print(curYokai)
			print("UR WATCH")
			match curYokai:
				"earth walker":
					$other.stream = load("res://sounds/medal_insert.ogg");
					$other.play(); 
					#await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()).timeout	
					await get_tree().create_timer(0.5).timeout	
					#$AudioStreamPlayer2D.volume_db = 5

					$AudioStreamPlayer2D.stream = load("sounds/ysp/earth walker/insert.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()).timeout	
					$AudioStreamPlayer2D.stream = load("sounds/ysp/earth walker/standby.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer(0.1).timeout	
					
					await spacekey
					$ywatch/AnimationPlayer.play("open")
					await get_tree().create_timer(0.2).timeout	
					
					$AudioStreamPlayer2D.stop(); 
					$AudioStreamPlayer2D.stream = load("sounds/ysp/earth walker/finish.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer($AudioStreamPlayer2D.stream.get_length() -0.2).timeout	
					$ywatch/AnimationPlayer.play("reset")
					var ass = get_tree().create_tween()
					$AudioStreamPlayer2D.volume_db = 0
					ass.tween_property(lemedal, "position:z", -2,0.15)
					ass.tween_callback(func():
						lemedal.position.z = 2
						var ass2 = get_tree().create_tween()
						ass2.tween_property(lemedal, "position", Vector3(0, 0.55, 1),0.3).set_trans(Tween.TRANS_CUBIC)
						ass2.tween_callback(func():
							endsequence(lemedal)
							putted = false
						)
					)
				_:
					$other.stream = load("sounds/medal_insert.ogg")
					$other.play()
					await get_tree().create_timer(0.5).timeout
					
					$AudioStreamPlayer2D.stream = load("sounds/ur/insert.ogg");
					$AudioStreamPlayer2D.play(); 
					await get_tree().create_timer(1.9).timeout
					if ResourceLoader.exists("res://sounds/yokai/"+curYokai+".ogg"):
						$yokainame.stream = load("res://sounds/yokai/"+curYokai+".ogg");
						$yokainame.play(); 
						$yokainame.volume_db = 7
						await get_tree().create_timer($yokainame.stream.get_length()).timeout	
					var ass = get_tree().create_tween()
					ass.tween_property(lemedal, "position:z", -2,0.15)
					ass.tween_callback(func():
						lemedal.position.z = 2
						var ass2 = get_tree().create_tween()
						ass2.tween_property(lemedal, "position", Vector3(0, 0.55, 1),0.3).set_trans(Tween.TRANS_CUBIC)
						ass2.tween_callback(func():
							endsequence(lemedal)
							putted = false
						)
					)
		elif watches[watch] == "model0":
		
			var lang = language+"/"
			if lang == "ptbr/":
				lang = ""
			$ywatch/AnimationPlayer.speed_scale = 2
			looptribe = song
			await(get_tree().create_timer(0.1).timeout)
			var ass = get_tree().create_tween()
			ass.tween_property(lemedal, "position", Vector3(0, 0.55,0),0.1)
			$AudioStreamPlayer2D.stream = load("res://sounds/model0/insert.ogg");
			$AudioStreamPlayer2D.play();
			await spacekey
			
			$ywatch/AnimationPlayer.play("spinright")
			$AudioStreamPlayer2D.stream = load("res://sounds/model0/"+lang+"summoning_time.ogg");
			$AudioStreamPlayer2D.play(); 
			await(get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()).timeout)
			
			model_0_looping = true
			$AudioStreamPlayer2D.stream = load("res://sounds/model0/"+song+".ogg");
			$AudioStreamPlayer2D.play(); 
			await spacekey
			var eff = func():
				await(get_tree().create_timer(1).timeout)
				get_tree().create_tween().tween_property($Camera3D, "position", $Camera3D.position + Vector3(0,1.9,0), 3)
			eff.call()
			$ywatch/AnimationPlayer.speed_scale = 1
			$ywatch/AnimationPlayer.play("spinleft")
			model_0_looping = false
			$spiral.anim(1.1 )
			$AudioStreamPlayer2D.stop();
			tribething(song, 1)
			 
			await(get_tree().create_timer(0.2).timeout)
			#$WorldEnvironment.environment.sky.sky_material.ground_bottom_color = Color(14/255.0,1/255.0,32/255.0)
			#get_tree().create_tween().tween_property($WorldEnvironment.environment.sky.sky_material, "ground_bottom_color:r", 14/255.0, 1)
			#get_tree().create_tween().tween_property($WorldEnvironment.environment.sky.sky_material, "ground_bottom_color:g", 1/255.0, 1)
			#get_tree().create_tween().tween_property($WorldEnvironment.environment.sky.sky_material, "ground_bottom_color:b", 32/255.0, 1)
			
			
			#get_tree().create_tween().tween_property($Camera3D, "position", $Camera3D.position + Vector3(0,2,0), 3)
			
			$AudioStreamPlayer2D.stream = load("res://sounds/model0/"+lang+"summoning_"+song+".ogg");
			$AudioStreamPlayer2D.play(); 
			$ywatch/AnimationPlayer.play("summon")
			await(get_tree().create_timer($AudioStreamPlayer2D.stream.get_length()-1).timeout)
			get_tree().create_tween().tween_property($Camera3D, "position", Vector3(0,2.87,0), 0.25)
			if ResourceLoader.exists("res://sounds/yokai/"+curYokai+".ogg"):
				$yokainame.stream = load("res://sounds/yokai/"+curYokai+".ogg");
				$yokainame.play(); 
				$yokainame.volume_db = 7
				await get_tree().create_timer($yokainame.stream.get_length()).timeout	
			
			putted = false
			var sass = get_tree().create_tween()
			sass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.20)
			$ywatch/AnimationPlayer.play("reset")
			#get_tree().create_tween().tween_property($WorldEnvironment.environment.sky.sky_material, "ground_bottom_color:r", defaultGroundColor[0]/255.0, 1)
			#get_tree().create_tween().tween_property($WorldEnvironment.environment.sky.sky_material, "ground_bottom_color:g", defaultGroundColor[1]/255.0, 1)
			#get_tree().create_tween().tween_property($WorldEnvironment.environment.sky.sky_material, "ground_bottom_color:b", defaultGroundColor[2]/255.0, 1)
			$spiral.stop()
			endsequence(lemedal)
		elif watches[watch] == "alien":
			$AudioStreamPlayer2D.stream = load("res://sounds/alien/alien.ogg")
			#await(get_tree().create_timer(0.3).timeout)
			var ass2 = get_tree().create_tween()
			ass2.tween_property(lemedal, "position", Vector3(0,0.7,0), 0.10)
			ass2.tween_callback(func():
				$AudioStreamPlayer2D.play()
			)
			await spacekey
			$AudioStreamPlayer2D.stream = load("res://sounds/alien/alien overdrive.ogg")
			$ywatch/AnimationPlayer.play("close")
			await(get_tree().create_timer(0.2).timeout)
			$AudioStreamPlayer2D.play()
			await(get_tree().create_timer(0.3).timeout)
			await(get_tree().create_timer(1.5).timeout)
			if ResourceLoader.exists("res://sounds/yokai/"+curYokai+".ogg"):
				$yokainame.stream = load("res://sounds/yokai/"+curYokai+".ogg");
				$yokainame.volume_db = 7
				$yokainame.play(); 
				await get_tree().create_timer($yokainame.stream.get_length()).timeout	
				var ass = get_tree().create_tween()
				ass.tween_property(lemedal, "position", Vector3(0,0.9,0), 0.20)
				ass.tween_callback(func():
					$ywatch/AnimationPlayer.play("close")
					var wass = get_tree().create_tween()
					wass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.10)
					wass.tween_callback(func():
						putted = false
						stopsettingmedalpos = false
					)
				)
		else:
			print("invalid")
		
		
func sequencechained(lemedal):
	
			await get_tree().create_timer(0.17).timeout
			var ass = get_tree().create_tween()
			ass.tween_property(lemedal, "position", Vector3(0,0.55,0), 0.20).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
			$tribesong.stream = load("sounds/modelu/enma chained.ogg");
			$tribesong.play(); 
			await get_tree().create_timer(1.2).timeout
			#$modelulight.anim(true, 4 - 1.2, $tribesong.stream.get_length() - 4)
			$modelulight.animalt()
			var edd = get_tree().create_tween()
			edd.tween_property($Camera3D, "position", $Camera3D.position + Vector3(0,1,0), 3)
			#await get_tree().create_timer(3).timeout
			#edd.kill()
			#var eass = get_tree().create_tween()
			#eass.tween_property($Camera3D, "position", Vector3(0, 2.87, 0), 3)
			
			await get_tree().create_timer($tribesong.stream.get_length() - 3).timeout
			$Sprite2D.incompchained()
			var wass = get_tree().create_tween()
			wass.tween_property(lemedal, "position", Vector3(0,0.55,1), 0.20)
			wass.tween_property($Camera3D, "position", $Camera3D.position - Vector3(0,1,0), 0.2)
			wass.tween_callback(func():
				putted = false
				stopsettingmedalpos = false
			)
	
func _process(delta: float) -> void:
	if model_0_looping && $AudioStreamPlayer2D.get_playback_position() >= $AudioStreamPlayer2D.stream.get_length() - 0.04:
		$AudioStreamPlayer2D.play(looppos.get(looptribe, 0))
	if OS.get_name().to_lower() == "android":
		if putted:
			var g = lerp(get_node("mobileshits/slsc").position.y, 700.0, 20 * delta)
			get_node("mobileshits/slsc").position.y = g
			get_node("mobileshits/watchchange2").position.y = g
			get_node("mobileshits/watchchange").position.y = g
		else:
			var g = lerp(get_node("mobileshits/slsc").position.y, 503.0, 20 * delta)
			get_node("mobileshits/slsc").position.y = g
			get_node("mobileshits/watchchange2").position.y = g
			get_node("mobileshits/watchchange").position.y = g
	if putted == false && stopsettingmedalpos == false:
		if changingmedals == true:
			for i in loadedmedals:
				if i.get_meta("works") == false:
					continue
				i.position.z = 0
				i.position.y = 1.25
		else:
			for i in loadedmedals:
				if i.get_meta("works") == false:
					continue
				i.position.z = 1
				i.position.y = 0.55
		
func _on_watchchange_pressed() -> void:
	if inspecting || putted|| changingmedals:
		return

	watch = (watch + 1) % watches.size()
	swapwatch()



func _on_watchchange_2_pressed() -> void:
	if inspecting || putted || changingmedals:
		return

	watch = (watch - 1) % watches.size()
	swapwatch()
func _on_proceeding_pressed() -> void:
	if inspecting or changingmedals:
		return
	if !putted:
		startsequence(loadedmedals[curmedal])
	elif putted:
		spacekey.emit()

func inspect(yk:String = "jibanyan"):
	if putted:
		return
	inspecting = true
	var isdream = false
	if watches[watch] == "dream" && medals.get(yk).get("hasdream") == true:
		isdream = true
	$inspector.showMedal(yk, curmedal)


func _on_slsc_button_down() -> void:
	$Sprite2D.visible = true
	if OS.get_name().to_lower() == "android":
		get_node("mobileshits").togglescrolbtn(true)
		get_node("mobileshits/slsc").position.x = -300
		get_node("mobileshits/watchchange").position.x = -300
		get_node("mobileshits/watchchange2").position.x = -300


func _on_interact_button_down() -> void:
	_on_proceeding_pressed()


func _on_medalthing_button_up() -> void:
	changingmedals = !changingmedals
	print("togglemedalselect")
	


func _on_medalleft_button_up() -> void:
	curmedal -=1
	if curmedal < 0:
		curmedal = 0
	calccurmedal(true)
	calcmedalx()
	

func _on_medalmiddle_button_up() -> void:
	changingmedals = !changingmedals
	

func _on_medalright_button_up() -> void:
	curmedal +=1
	if curmedal > loadedmedals.size()-1:
		curmedal = loadedmedals.size()-1
 
	calccurmedal(true)
	calcmedalx()
