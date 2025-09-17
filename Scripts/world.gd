extends Node2D

var score : int
var levels : Array[PackedScene]
var level_index : int
var rng = RandomNumberGenerator.new()

func _ready():
	level_index = 0
	score = 0
	load_levels()
	go_to_next_level()

func load_levels():
	levels.clear()
	var path := "res://Scenes/Levels/level0%d_%d.tscn"
	for x in 3:
		levels.append(load(path % [x + 1, rng.randi() % 3]))

## opens portal
func open_portal():
	get_tree().call_group("Portal", "set_active", true)

## removes current level and add the next level
func go_to_next_level():
	var current_level = get_child(0)
	if current_level != $Player:
		current_level.queue_free()
	
	if level_index == 3:
		load_levels()
		level_index = 0
	
	var next_level = levels[level_index].instantiate()
	add_child(next_level)
	move_child(next_level, 0)
	level_index += 1
	score += 1
	$CanvasLayer/Score.text = "%d" % score
	
func _on_player_entered_portal():
	go_to_next_level()

func _on_player_killed_all_enemies():
	open_portal()

	
			
