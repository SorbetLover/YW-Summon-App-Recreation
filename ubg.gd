extends Sprite3D


func _ready() -> void:
	self.modulate.a = 0

func anim(wi:bool = false) -> void:
	if wi == true:
		get_tree().create_tween().tween_property(self, "modulate:a", 1, 0.2)
	else:
		get_tree().create_tween().tween_property(self, "modulate:a", 0, 0.2)
		
