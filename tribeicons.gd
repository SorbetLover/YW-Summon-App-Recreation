extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in ["brave", "mysterious", "tough", "charming", "heartful", "shady", "eerie", "slippery", "kaima", "enma"]:
		var eh = Sprite2D.new()
		eh.texture = load("res://tribes/"+i+".png")
		eh.name = i
		eh.scale = Vector2(0.5,0.5)
		eh.position.x = 40
		eh.z_index = 19	
		add_child(eh)
		eh.set_meta("defy", -300)
		eh.position.y = -300
