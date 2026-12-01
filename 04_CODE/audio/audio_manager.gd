extends Node
class_name AudioManager
@export var music: AudioStreamPlayer
@export var effects: AudioStreamPlayer
func play_music(stream: AudioStream) -> void:
 if music: music.stream=stream; music.play()
func play_effect(stream: AudioStream) -> void:
 if effects: effects.stream=stream; effects.play()
func stop_music() -> void:
 if music: music.stop()
