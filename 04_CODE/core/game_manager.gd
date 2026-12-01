extends Node
signal match_started
signal match_finished(winner)
var selected_mode := "quick"
var fighters: Array[Node]=[]
var match_active:=false
func start_match(scene: PackedScene) -> void:
 if not scene: push_error("Scene de combat non assignée"); return
 get_tree().change_scene_to_packed(scene)
 match_active=true; match_started.emit()
func finish_match(winner: Node) -> void:
 match_active=false; match_finished.emit(winner)
