extends Node2D

@export var spike_scene: PackedScene
@export var min_repeats = 2
@export var max_repeats = 5

@export var base_fall_speed = 220.0
@export var current_fall_speed = 220.0

@export var base_min_spawn_time = 0.95
@export var base_max_spawn_time = 1.5
@export var min_allowed_spawn_time = 0.4

var speed_timer = 0.0
var elapsed_seconds = 0


@onready var spawn_timer: Timer = $SpawnTimer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_next_timer() # Replace with function body.

func start_next_timer() -> void:
	var speed_multiplier = maxf(current_fall_speed / base_fall_speed, 0.1)
	var min_t = maxf(base_min_spawn_time / speed_multiplier, min_allowed_spawn_time)
	var max_t = maxf(base_max_spawn_time / speed_multiplier, min_allowed_spawn_time)
	
	spawn_timer.wait_time = randf_range(min_t, max_t)
	spawn_timer.one_shot = true
	spawn_timer.start()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_spawn_timer_timeout() -> void:
	spawn_spike()
	start_next_timer()# Replace with function body.

func spawn_spike() -> void:
	var spike := spike_scene.instantiate()
	add_child(spike)
	
	spike.fall_speed = current_fall_speed
	
	var repeats = randi_range(min_repeats, max_repeats)
	spike.setup(repeats)
	
	var screen_width = get_viewport_rect().size.x
	var half_w = spike.total_width / 2.0
	var random_x = randf_range(half_w, maxf(half_w, screen_width - half_w))
	
	spike.position = Vector2(random_x, -50.0)
	
func _process(delta: float) -> void:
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
