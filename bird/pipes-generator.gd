extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

@export var pipe_scene: PackedScene

@export var min_y = 700.0
@export var max_y = 400.0

@export var spawn_x = 400

@onready var score_label: Label = $CanvasLayer/ScoreLabel

@onready var game_over_panel: Control = $CanvasLayer/GameOverPanel

var score = 0


func _on_pipe_timer_timeout() -> void:
	print("Tworzę nową rurę!")
	if pipe_scene == null:
		return
	
	var new_pipe = pipe_scene.instantiate()
	new_pipe.position = Vector2(spawn_x, randf_range(min_y,max_y))
	new_pipe.scored.connect(addScore)
	add_child(new_pipe) # Replace with function body.


func addScore() -> void:
	score += 1
	score_label.text = str(score)
	
	
func _on_bird_touched() -> void:
	game_over_panel.visible = true
	get_tree().paused = true
	


func _on_restart_touch_pressed() -> void:
	score = 0
	score_label.text = str(score)
	get_tree().paused = false
	get_tree().reload_current_scene() # Replace with function body.
