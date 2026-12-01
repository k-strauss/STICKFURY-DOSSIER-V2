extends CanvasLayer
func toggle_pause() -> void:
	get_tree().paused=!get_tree().paused
	visible=get_tree().paused
