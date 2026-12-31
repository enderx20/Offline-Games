extends Area2D

signal collected

@export var fall_speed = 220.0
@export var colors: Array[Color] = [Color.RED, Color.BLUE, Color(1.0, 0.783, 0.005, 1.0)]

@onready var sprite: Sprite2D = $Sprite2D

var current_color = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_color = randi() % colors.size()
	sprite.modulate = colors[current_color]# Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += fall_speed * delta
	
	var screen_height = get_viewport_rect().size.y
	if position.y > screen_height + 100.0:
		queue_free()


func _on_color_timer_timeout() -> void:
	current_color = (current_color + 1) % colors.size()
	sprite.modulate = colors[current_color] # Replace with function body.


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ballon":
		collected.emit()
		queue_free() # Replace with function body.
