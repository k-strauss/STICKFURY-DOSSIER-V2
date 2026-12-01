extends CanvasLayer
func update_health(bar: ProgressBar, current: float, maximum: float) -> void:
	bar.max_value=maximum
	bar.value=current
