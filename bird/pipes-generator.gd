extends Node2D


# Called when the node enters the scene tree for the first time.
# Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.





@export var min_y = 700.0
@export var max_y = 400.0

@export var spawn_x = 400

@onready var score_label: Label = $CanvasLayer/ScoreLabel

@onready var game_over_panel: Control = $CanvasLayer/GameOverPanel

@onready var pipe_timer: Timer = $PipeTimer

@onready var menu_panel: Control = $CanvasLayer/Menu

@onready var trophies_panel: Control = $CanvasLayer/Trophies

@onready var map_change_panel: Control = $CanvasLayer/MapChange

@export var ground_maps: Array[TileMapLayer] = []
@export var backgrounds: Array[TextureRect] = []
static var current_map = 0

@export var pipes: Array[PackedScene] = [] 

@export var map_menu: Control

var score = 0

const save_path = "user://best.cfg"
var best = 0

static var show_menu = true



func save_best() -> void:
	var config = ConfigFile.new()
	config.load(save_path)
	config.set_value("stats-bird", "best", best)
	config.save(save_path)
func load_best() -> void:
	var config = ConfigFile.new()
	if config.load(save_path) == OK:
		best = config.get_value("stats-bird","best",0)
	else:
		best = 0
	var best_label : Label = $CanvasLayer/Menu/Best
	var best_label2 : Label = $CanvasLayer/GameOverPanel/Best
	best_label.text = "BEST:\n" + str(best)
	best_label2.text = "BEST:\n" + str(best)
	
		
		
func apply_map() -> void:
	for i in range(ground_maps.size()):
		var is_active = (i == current_map)
		ground_maps[i].enabled = is_active
		backgrounds[i].visible = is_active
	
		
func change_map(num) -> void:
	current_map = num
	apply_map()
		 
 

func _ready() -> void:
	load_best()
	trophies_panel.update_all_bars(best)
	trophies_panel.visible = false
	map_change_panel.visible = false
	if show_menu:
		menu_panel.visible = true
		game_over_panel.visible = false
		get_tree().paused = true
	else:
		menu_panel.visible = false
		game_over_panel.visible = false
		get_tree().paused = false
	show_menu = true

func _on_pipe_timer_timeout() -> void:
	var active_pipe = pipes[current_map]
	
	if active_pipe == null:
		return
	var chance = randf()
	
	
	if chance < 0.7:
		
		var new_pipe = active_pipe.instantiate()
		new_pipe.position = Vector2(spawn_x, randf_range(min_y,max_y))
		new_pipe.scored.connect(addScore)
		add_child(new_pipe)
	else:
		pipe_timer.stop()
		for i in range(2):
			var new_pipe = active_pipe.instantiate()
			new_pipe.position = Vector2(spawn_x, randf_range(min_y,max_y))
			new_pipe.scored.connect(addScore)
			add_child(new_pipe)
			await get_tree().create_timer(2).timeout
		pipe_timer.start()
	 # Replace with function body.


func addScore() -> void:
	score += 1
	score_label.text = str(score)
	if score > best:
		best = score
		save_best()
		trophies_panel.update_all_bars(best)
	if score % 2 == 0:
		pipe_timer.wait_time -= 0.01
		print(pipe_timer.wait_time)
	if score % 10 == 0:
		pipe_timer.wait_time -= 0.1
		print(pipe_timer.wait_time)
	
	
func _on_bird_touched() -> void:
	game_over_panel.visible = true;
	load_best()
	get_tree().paused = true
	
	


func _on_restart_touch_pressed() -> void:
	score = 0
	score_label.text = str(score)
	show_menu = false
	get_tree().reload_current_scene()
	
	


func _on_play_touch_pressed() -> void:
	menu_panel.visible = false
	
	get_tree().paused = false
	
	 # Replace with function body.
	


func _on_home_touch_pressed() -> void:
	show_menu = true
	get_tree().reload_current_scene() # Replace with function body.


func _on_trophies_touch_pressed() -> void:
	menu_panel.visible = false
	trophies_panel.visible = true
	


	
	


func _on_map_change_touch_pressed() -> void:
	menu_panel.visible =false
	map_change_panel.visible = true
	map_menu.update_map_menu()# Replace with function body.


func _on_pause_pressed() -> void:
	if get_tree().paused:
		get_tree().paused = false
	else:
		get_tree().paused = true # Replace with function body.


func _on_home_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main.tscn") # Replace with function body.
