extends CanvasLayer
class_name MobileControls
signal action_pressed(action: String)
func emit_action(action: String) -> void: action_pressed.emit(action)
# Connecter les boutons tactiles du CanvasLayer à emit_action via leurs signaux.
