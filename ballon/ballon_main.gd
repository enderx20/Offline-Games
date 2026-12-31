extends Node2D

@export var spike_scene: PackedScene
@export var min_repeats = 2
@export var max_repeats = 5

@export var base_fall_speed = 220.0
@export var current_fall_speed = 220.0

@export var base_min_spawn_time = 0.95
@export var base_max_spawn_time = 1.5
@export var min_allowed_spawn_time = 0.4

@export var bubble_scene: PackedScene
@export var min_bubble_time = 1.0
@export var max_bubble_time = 2.5
@export var bubble_margin = 40.0

var score = 0
var speed_timer = 0.0
var elapsed_seconds = 0

@onready var bubble_timer: Timer = $BubbleTimer
@onready var spawn_timer: Timer = $SpawnTimer
@onready var score_label: Label = $ScoreLabel
@onready var gameOver_panel: Control = $CanvasLayer/GameOver
@onready var gameStart_panel:Control = $CanvasLayer/GameStart

var best = 0
const save_path = "user://best.cfg"

static var show_menu = true

@export var orb_scene: PackedScene
@export var min_orb_time = 10.0
@export var max_orb_time = 20.0
@export var invincibility_duration = 7.0
@export var invincible_texture:Texture2D
@export var golden_texture:Texture2D

@onready var orb_timer = $OrbTimer
@onready var ballon_sprite = $Ballon/Sprite2D

var normal_texture:Texture2D
var is_invincible = false
var invincibility_timer = 0.0

@export var magnet_scene: PackedScene
@export var magnet_duration = 7.0
@export var magnet_radius = 250.0
@export var magnet_pull_speed = 450.0

@onready var ballon:Node2D = $Ballon
@export var gold_bubble_texture: Texture2D

var is_magnet_active = false
var magnet_timer = 0.0


func save_best() -> void:
	var config = ConfigFile.new()
	config.load(save_path)
	config.set_value("stats-ballon", "best", best)
	config.save(save_path)
func load_best() -> void:
	var config = ConfigFile.new()
	if config.load(save_path) == OK:
		best = config.get_value("stats-ballon","best",0)
	else:
		best = 0
	var best_label : Label = $CanvasLayer/GameOver/best_label
	var best_label2: Label = $CanvasLayer/GameStart/BestNum
	best_label.text = str(best)
	best_label2.text =str(best)
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_best()
	if best >= 100:
		ballon_sprite.texture = golden_texture
		score_label.add_theme_color_override("font_color", Color.GOLD)
	normal_texture = ballon_sprite.texture
	start_next_orb_timer()
	gameOver_panel.visible = false
	if show_menu:
		gameStart_panel.visible = true
		get_tree().paused = true
	else:
		gameStart_panel.visible = false
		
	
	start_next_timer()
	start_next_bubble_timer()
	update_score_ui() # Replace with function body.

func start_next_timer() -> void:
	var speed_multiplier = maxf(current_fall_speed / base_fall_speed, 0.1)
	var min_t = maxf(base_min_spawn_time / speed_multiplier, min_allowed_spawn_time)
	var max_t = maxf(base_max_spawn_time / speed_multiplier, min_allowed_spawn_time)
	
	spawn_timer.wait_time = randf_range(min_t, max_t)
	spawn_timer.one_shot = true
	spawn_timer.start()
	
func start_next_bubble_timer() -> void:
	bubble_timer.wait_time = randf_range(min_bubble_time, max_bubble_time)
	bubble_timer.one_shot = true
	bubble_timer.start()
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_spawn_timer_timeout() -> void:
	spawn_spike()
	start_next_timer()# Replace with function body.

func spawn_spike() -> void:
	var spike := spike_scene.instantiate()
	add_child(spike)
	
	spike.fall_speed = current_fall_speed
	spike.touched.connect(game_over)
	
	var repeats = randi_range(min_repeats, max_repeats)
	spike.setup(repeats)
	
	var screen_width = get_viewport_rect().size.x
	var half_w = spike.total_width / 2.0
	var random_x = randf_range(half_w, maxf(half_w, screen_width - half_w))
	
	spike.position = Vector2(random_x, -50.0)
	
func _process(delta: float) -> void:
	if is_magnet_active:
		magnet_timer -= delta
		if magnet_timer <= 0.0:
			is_magnet_active = false
		else:
			for bubble in get_tree().get_nodes_in_group("bubbles"):
				var dist = bubble.global_position.distance_to(ballon.global_position)
				if dist <= magnet_radius:
					bubble.global_position = bubble.global_position.move_toward(
						ballon.global_position,
						magnet_pull_speed * delta
					)
	if is_invincible:
		invincibility_timer -= delta
		if invincibility_timer <= 0.0:
			is_invincible = false
			ballon_sprite.texture = normal_texture
	speed_timer += delta
	if speed_timer >= 10.0:
		speed_timer -= 10.0
		elapsed_seconds += 10
		if elapsed_seconds % 30 == 0:
			current_fall_speed += 100.0
			print(current_fall_speed)
		else:
			current_fall_speed += 10.0
			print(current_fall_speed) 


func _on_bubble_timer_timeout() -> void:
	spawn_bubble()
	start_next_bubble_timer()# Replace with function body.
	
func spawn_bubble() -> void:
	var bubble := bubble_scene.instantiate()
	add_child(bubble)
	bubble.add_to_group("bubbles")
	
	bubble.fall_speed = current_fall_speed
	bubble.collected.connect(_on_bubble_collected)
	
	if best >= 100:
		bubble.get_node("Sprite2D").texture = gold_bubble_texture
	
	var screen_width = get_viewport_rect().size.x
	var random_x = randf_range(bubble_margin, screen_width - bubble_margin)
	bubble.position = Vector2(random_x, -50.0)
	
func _on_bubble_collected():
	score += 1
	if score > best:
		best = score
		save_best()
		if best >= 100:
			make_bubbles_gold()
	update_score_ui()
	
func make_bubbles_gold() -> void:
	for bubble in get_tree().get_nodes_in_group("bubbles"):
		bubble.get_node("Sprite2D").modulate = Color.GOLD
		score_label.add_theme_color_override("font_color", Color.GOLD)
func update_score_ui () -> void:
	score_label.text = str(score)
	
func game_over() -> void:
	if is_invincible:
		return
	load_best()
	get_tree().paused = true
	gameOver_panel.visible = true
	


func _on_play_again_touch_pressed() -> void:
	get_tree().paused = false
	show_menu = false
	get_tree().reload_current_scene()# Replace with function body.


func _on_start_touch_pressed() -> void:
	gameStart_panel.visible = false
	get_tree().paused = false # Replace with function body.

func start_next_orb_timer() -> void:
	orb_timer.wait_time = randf_range(min_orb_time, max_orb_time)
	orb_timer.one_shot = true
	orb_timer.start()

func _on_orb_timer_timeout() -> void:
	if randf() < 0.5:
		spawn_orb()
	else:
		spawn_magnet()
	start_next_orb_timer()
	start_next_orb_timer() # Replace with function body.

func spawn_orb() -> void:
	var orb := orb_scene.instantiate()
	add_child(orb)
	orb.fall_speed = current_fall_speed
	orb.collected.connect(_on_orb_collected)
	
	var screen_width = get_viewport_rect().size.x
	var random_x = randf_range(bubble_margin,screen_width - bubble_margin)
	orb.position = Vector2(random_x, -50.0)
	
func _on_orb_collected() -> void:
	is_invincible = true
	invincibility_timer = invincibility_duration
	ballon_sprite.texture = invincible_texture
	
func spawn_magnet() -> void:
	var magnet = magnet_scene.instantiate()
	add_child(magnet)
	
	magnet.fall_speed = current_fall_speed
	magnet.collected.connect(_on_magnet_collected)
	
	var screen_width = get_viewport_rect().size.x
	var random_x = randf_range(bubble_margin, screen_width - bubble_margin)
	magnet.position = Vector2(random_x, -50.0)
func _on_magnet_collected () -> void:
	is_magnet_active = true
	magnet_timer = magnet_duration


func _on_home_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main.tscn") # Replace with function body.


func _on_pause_pressed() -> void:
	if get_tree().paused:
		get_tree().paused = false
	else:
		get_tree().paused = true # Replace with function body.
