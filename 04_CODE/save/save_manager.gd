extends Node
class_name SaveManager
const PATH="user://stickfury_save.json"
func save_data(data: Dictionary) -> bool:
 var file=FileAccess.open(PATH,FileAccess.WRITE)
 if file==null: return false
 file.store_string(JSON.stringify(data)); return true
func load_data() -> Dictionary:
 if not FileAccess.file_exists(PATH): return {}
 var file=FileAccess.open(PATH,FileAccess.READ)
 if file==null: return {}
 var parsed=JSON.parse_string(file.get_as_text())
 return parsed if parsed is Dictionary else {}
