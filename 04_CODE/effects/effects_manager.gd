extends Node
func spawn_effect(scene: PackedScene, position: Vector2) -> Node:
	if not scene: return null
	var instance=scene.instantiate()
	get_tree().current_scene.add_child(instance)
	instance.global_position=position
	return instance
