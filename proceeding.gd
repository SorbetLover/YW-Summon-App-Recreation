extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.position.x = (get_viewport_rect().end.x /2) - self.size.x / 2
	self.position.y = (get_viewport_rect().end.y /2) - self.size.y / 2
	self.modulate.a = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
