extends Node3D
func _enter_tree() -> void:
	get_tree().node_added.connect(func(node: Node):
		if node is Light3D:
			node.shadow_enabled = false
	)
