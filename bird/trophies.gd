extends Control

@export var bar_stages: Array[Texture2D] = []

@onready var bar_1: TextureRect = $AchievementsContainer/Achievement1/ProgressBar
@onready var icon_1: TextureRect = $AchievementsContainer/Achievement1/Icon


func update_bar(bar: TextureRect, icon: TextureRect, current_value, goal) -> bool:
	if bar_stages.is_empty() or goal <= 0:
		return false
	var progress = clampf(float(current_value)/ float(goal), 0.0, 1.0)
	
	var index = clampi(int(progress * (bar_stages.size() - 1)), 0, bar_stages.size() - 1)
	bar.texture = bar_stages[index]
	
	var unlocked = current_value >= goal
	if unlocked:
		icon.modulate = Color(1,1,1,1)
	else:
		icon.modulate = Color(0.4,0.4,0.4,0.8)
	return unlocked
func update_all_bars(best_score) -> void:
	update_bar(bar_1, icon_1, best_score, 20)
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
