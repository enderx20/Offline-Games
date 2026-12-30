extends CharacterBody2D



@export var max_tilt_deg = 18.0
@export var tilt_sensitivity = 0.08
@export var tilt_smooth = 10.0
@export var drag_speed = 1.0
@export var margin = 40.0

var target_tilt = 0.0
var is_dragging = false

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		is_dragging = event.pressed
		if not is_dragging:
			target_tilt = 0.0
	elif event is InputEventScreenDrag and is_dragging:
		position.x += event.relative.x * drag_speed
		
		var screen_width = get_viewport_rect().size.x
		position.x = clampf(position.x , margin,screen_width - margin)
	
		var tilt_amount = clampf(event.relative.x * tilt_sensitivity, -1.0,1.0)
		target_tilt = deg_to_rad(max_tilt_deg) * tilt_amount
	
func _physics_process(delta: float) -> void:
	rotation = lerp(rotation, target_tilt, tilt_smooth * delta)
	
	target_tilt = lerp(target_tilt, 0.0,tilt_smooth * delta)

	
	
	
	
	move_and_slide()
