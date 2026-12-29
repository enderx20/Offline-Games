extends Control

@export var bar_stages: Array[Texture2D] = []

@onready var bar_1: TextureRect = $AchievementsContainer/Achievement1/ProgressBar
@onready var icon_1: TextureRect = $AchievementsContainer/Achievement1/Icon

@onready var bar_2: TextureRect = $AchievementsContainer/Achievement2/ProgressBar
@onready var icon_2: TextureRect = $AchievementsContainer/Achievement2/Icon

@onready var bar_3: TextureRect = $AchievementsContainer/Achievement3/ProgressBar
@onready var icon_3: TextureRect = $AchievementsContainer/Achievement3/Icon

@onready var bar_4: TextureRect = $AchievementsContainer/Achievement4/ProgressBar
@onready var icon_4: TextureRect = $AchievementsContainer/Achievement4/Icon

@onready var bar_5: TextureRect = $AchievementsContainer/Achievement5/ProgressBar
@onready var icon_5: TextureRect = $AchievementsContainer/Achievement5/Icon

@onready var bar_6: TextureRect = $AchievementsContainer/Achievement6/ProgressBar
@onready var icon_6: TextureRect = $AchievementsContainer/Achievement6/Icon

var unlocked_maps = [true,false,false,false]
var unlocked_skins = [true, false, false,false]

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
	unlocked_maps[0] = true
	unlocked_maps[1] = update_bar(bar_1, icon_1, best_score, 10)
	unlocked_skins[0] = true
	unlocked_skins[1] = update_bar(bar_2, icon_2, best_score, 15)
	unlocked_maps[2] = update_bar(bar_3,icon_3,best_score, 30)
	unlocked_skins[2] = update_bar(bar_4,icon_4,best_score,35)
	unlocked_maps[3] = update_bar(bar_5,icon_5,best_score,50)
	unlocked_skins[3] = update_bar(bar_6,icon_6,best_score,55)
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
