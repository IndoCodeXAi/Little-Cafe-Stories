extends Node2D

const MENU_SCENE := "res://scenes/main_menu/main_menu.tscn"

@onready var player = $Player
@onready var cafe_map = $CafeMap
@onready var hud = $HUDLayer/CafeHUD


func _ready() -> void:
	player.interaction_requested.connect(_try_interact)
	hud.movement_changed.connect(player.set_touch_direction)
	hud.interaction_requested.connect(_try_interact)
	hud.pause_requested.connect(_toggle_pause)
	hud.menu_requested.connect(_return_to_menu)
	hud.set_hint("WALK AROUND • TAP A OR PRESS E TO INTERACT")


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		_toggle_pause()


func _try_interact() -> void:
	if get_tree().paused:
		return
	var item: Dictionary = cafe_map.nearest_interactable(player.global_position)
	if item.is_empty():
		hud.set_hint("NOTHING CLOSE BY")
		return
	hud.show_message(item["name"], item["message"])


func _toggle_pause() -> void:
	var should_pause := not get_tree().paused
	get_tree().paused = should_pause
	hud.set_paused(should_pause)


func _return_to_menu() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(MENU_SCENE)
