extends Control

@export var map_buttons: Array[TextureRect] = []
@onready var trophies_panel: Control = $"../Trophies"
static var selected_map = 0

@export var bird: CharacterBody2D 

@export var skin_buttons: Array[TextureRect] = []
@export var game_manager: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_map_menu()
	
	# Replace with function body.
func update_map_menu() -> void:
		for i in range(map_buttons.size()):
			map_buttons[i].visible = trophies_panel.unlocked_maps[i]
			if i != selected_map:
				map_buttons[i].modulate = Color(0.4,0.4,0.4,0.8)
				
			else:
				map_buttons[i].modulate = Color(1,1,1,1)
				game_manager.change_map(i)
		for i in range(skin_buttons.size()):
			skin_buttons[i].visible = trophies_panel.unlocked_skins[i]
			if i != bird.current_skin:
				skin_buttons[i].modulate = Color(0.4,0.4,0.4,0.8)
			else:
				skin_buttons[i].modulate = Color(1,1,1,1)
			





func _on_map_1_touch_pressed() -> void:
	selected_map = 0
	update_map_menu() # Replace with function body.


func _on_map_2_touch_pressed() -> void:
	selected_map = 1
	update_map_menu()
	 # Replace with function body.


func _on_skin_1_touch_pressed() -> void:
	bird.current_skin = 0
	update_map_menu() # Replace with function body.


func _on_skin_2_touch_pressed() -> void:
	bird.current_skin = 1
	update_map_menu()# Replace with function body.


func _on_map_3_touch_pressed() -> void:
	selected_map = 2
	update_map_menu() # Replace with function body.


func _on_skin_3_touch_pressed() -> void:
	bird.current_skin = 2
	update_map_menu()# Replace with function body.


func _on_map_4_touch_pressed() -> void:
	selected_map = 3
	update_map_menu()# Replace with function body.


func _on_skin_4_touch_pressed() -> void:
	bird.current_skin = 3
	update_map_menu() # Replace with function body.
