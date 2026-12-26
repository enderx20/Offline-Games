extends Node2D

@export var speed = 200.0

# Called when the node enters the scene tree for the first time.
signal scored

var already_scored = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position.x -= speed * delta
	if position.x < -600:
		queue_free()
		


func _on_score_area_body_entered(body: Node2D) -> void:
	if body.name == "Bird" and not already_scored:
		already_scored = true
		scored.emit()
		 
	
		 
