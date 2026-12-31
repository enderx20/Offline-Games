extends Area2D


# Called when the node enters the scene tree for the first time.
signal collected

@export var fall_speed = 220.0# Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += fall_speed * delta
	
	var screen_height = get_viewport_rect().size.y
	if position.y > screen_height + 100.0:
		queue_free()
		


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ballon":
		collected.emit()
		queue_free() # Replace with function body.
