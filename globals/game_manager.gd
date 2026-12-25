extends Node

const MAIN = preload("res://scenes/main/main.tscn")
const LEVEL_SCENES: Array[PackedScene] = [
	preload("res://scenes/level_base/level_1.tscn"),
	preload("res://scenes/level_base/level_2.tscn"),
	preload("res://scenes/level_base/level_3.tscn")
]

var current_level: int:
	get: return level_index
	
var level_index: int = -1


func load_next_level() -> void:
	level_index += 1
	if level_index >= LEVEL_SCENES.size(): 
		level_index = 0
		
	get_tree().change_scene_to_packed(LEVEL_SCENES[level_index])
	
func load_main() -> void:
	level_index = -1
	ScoreManager.commit_run()
	get_tree().change_scene_to_packed(MAIN)


func reload_current_level() -> void:
	if level_index < 0 or level_index >= LEVEL_SCENES.size():
		return
	get_tree().change_scene_to_packed(LEVEL_SCENES[level_index])
