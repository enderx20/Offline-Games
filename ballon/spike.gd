extends Area2D

@export var fall_speed = 220.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var base_collision: CollisionPolygon2D = $CollisionPolygon2D
# Called when the node enters the scene tree for the first time.

var total_width = 0.0

func setup(repeats) -> void:
	var tex_size: Vector2 = sprite.texture.get_size()
	

	var new_size := Vector2(tex_size.x * repeats, tex_size.y)
	sprite.region_rect = Rect2(Vector2.ZERO, new_size)
	total_width = new_size.x
	
	var scaled_spike_w = tex_size.x * sprite.scale.x
	total_width = scaled_spike_w * repeats
	

	var start_x = -total_width / 2.0 + scaled_spike_w / 2.0
	base_collision.position.x = start_x
	

	for i in range(1, repeats):
		var new_poly = base_collision.duplicate()
		new_poly.position.x = start_x + i * scaled_spike_w
		add_child(new_poly) # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += fall_speed * delta
	
	var screen_height = get_viewport_rect().size.y
	if position.y > screen_height + 100.0:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ballon":
		get_tree().reload_current_scene() # Replace with function body.
