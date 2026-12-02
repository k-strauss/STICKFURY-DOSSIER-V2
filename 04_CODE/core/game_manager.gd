extends Node
class_name GameManager

signal match_started
signal match_finished(winner: Node)

var selected_mode := "quick"
var fighters: Array[Node] = []
var match_active := false

func start_match(scene: PackedScene) -> void:
	if scene == null:
		push_error("GameManager: scène de combat non assignée.")
		return
	var error := get_tree().change_scene_to_packed(scene)
	if error != OK:
		push_error("GameManager: impossible de charger la scène (%s)." % error)
		return
	match_active = true
	match_started.emit()

func finish_match(winner: Node) -> void:
	if not match_active:
		return
	match_active = false
	match_finished.emit(winner)
