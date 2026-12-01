extends Node
@export var music_player: AudioStreamPlayer
@export var sfx_player: AudioStreamPlayer
func play_music(stream: AudioStream) -> void:
	if music_player: music_player.stream=stream; music_player.play()
func play_sfx(stream: AudioStream) -> void:
	if sfx_player: sfx_player.stream=stream; sfx_player.play()
