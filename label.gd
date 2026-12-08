extends Label


func _ready() -> void:
	self.position.x = (get_viewport_rect().end.x /2) - self.size.x / 2
