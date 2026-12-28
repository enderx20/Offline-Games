extends CharacterBody2D

@export var gravity = 900.0
@export var flight_force = -350

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D

var is_touched = false
var is_alive = true
static var current_skin = 1

signal touched

func _input(event: InputEvent) -> void:
	if not is_alive:
		return
	
	if event is InputEventScreenTouch:
		is_touched = event.pressed
		if is_touched:
			animation.play('flying' + str(current_skin))
		else:
			animation.play("falling" + str(current_skin))
		
func _physics_process(delta: float) -> void:
	if not is_alive:
		return
	if is_touched:
		velocity.y = flight_force
		
	else :
		velocity.y += gravity * delta
		
	move_and_slide()
	
	if get_slide_collision_count() > 0:
		is_alive = false
		animation.stop()
		touched.emit()
		
