extends Control
func open_panel(panel: Control) -> void:
	for child in get_children():
		if child is Control: child.visible=false
	panel.visible=true
