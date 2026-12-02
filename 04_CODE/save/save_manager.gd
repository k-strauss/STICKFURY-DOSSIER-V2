extends Node
class_name SaveManager

const PATH := "user://stickfury_save.json"
const SAVE_VERSION := 1

func save_data(data: Dictionary) -> bool:
	var payload := data.duplicate(true)
	payload["save_version"] = SAVE_VERSION
	var file := FileAccess.open(PATH, FileAccess.WRITE)
	if file == null:
		push_error("SaveManager: ouverture en écriture impossible (%s)." % FileAccess.get_open_error())
		return false
	file.store_string(JSON.stringify(payload, "\t"))
	return file.get_error() == OK

func load_data() -> Dictionary:
	if not FileAccess.file_exists(PATH):
		return {}
	var file := FileAccess.open(PATH, FileAccess.READ)
	if file == null:
		push_error("SaveManager: ouverture en lecture impossible.")
		return {}
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not parsed is Dictionary:
		push_warning("SaveManager: fichier de sauvegarde invalide.")
		return {}
	var data: Dictionary = parsed
	if int(data.get("save_version", 0)) > SAVE_VERSION:
		push_warning("SaveManager: sauvegarde créée par une version plus récente.")
		return {}
	return data
