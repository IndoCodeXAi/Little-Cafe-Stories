extends Control

const GAME_SCENE := "res://scenes/world/cafe_game.tscn"

var notice := ""


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	_build_buttons()
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("#30253b"))
	for x in range(0, 320, 16):
		draw_line(Vector2(x, 0), Vector2(x, 180), Color("#3d3046"), 1.0)
	for y in range(0, 180, 16):
		draw_line(Vector2(0, y), Vector2(320, y), Color("#3d3046"), 1.0)

	draw_rect(Rect2(18, 19, 284, 138), Color("#f3d9a1"))
	draw_rect(Rect2(22, 23, 276, 130), Color("#fff1cc"))
	draw_rect(Rect2(22, 23, 276, 22), Color("#c47761"))
	draw_string(ThemeDB.fallback_font, Vector2(52, 40), "LITTLE CAFE STORIES", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#fff3d4"))
	draw_rect(Rect2(34, 52, 94, 92), Color("#dcbf8c"))
	draw_rect(Rect2(39, 57, 84, 82), Color("#9c6755"))
	draw_rect(Rect2(44, 64, 74, 20), Color("#f5d894"))
	draw_rect(Rect2(44, 91, 74, 48), Color("#bb805c"))
	draw_rect(Rect2(49, 96, 64, 38), Color("#e6bc7e"))
	draw_rect(Rect2(60, 109, 40, 4), Color("#996044"))
	draw_rect(Rect2(67, 101, 25, 8), Color("#fff1cc"))
	draw_rect(Rect2(66, 112, 26, 17), Color("#8d6958"))
	draw_rect(Rect2(70, 114, 18, 11), Color("#f7e7c2"))
	draw_string(ThemeDB.fallback_font, Vector2(42, 149), "A SMALL CAFE, A NEW BEGINNING", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("#634d48"))

	if not notice.is_empty():
		draw_rect(Rect2(139, 151, 164, 16), Color("#634d48"))
		draw_string(ThemeDB.fallback_font, Vector2(145, 162), notice, HORIZONTAL_ALIGNMENT_LEFT, 151, 8, Color("#fff1cc"))


func _build_buttons() -> void:
	_add_button("NEW GAME", Rect2(151, 56, 144, 22), _start_game)
	var continue_button := _add_button("CONTINUE  -  LATER", Rect2(151, 83, 144, 20), _show_save_notice)
	continue_button.disabled = true
	_add_button("SETTINGS", Rect2(151, 108, 68, 20), _show_settings)
	_add_button("CREDITS", Rect2(227, 108, 68, 20), _show_credits)


func _add_button(label: String, rect: Rect2, callback: Callable) -> Button:
	var button := Button.new()
	button.text = label
	button.position = rect.position
	button.size = rect.size
	button.focus_mode = Control.FOCUS_ALL
	button.add_theme_font_size_override("font_size", 9)

	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#d99969")
	normal.border_color = Color("#765043")
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(2)
	button.add_theme_stylebox_override("normal", normal)
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#efb87a")
	button.add_theme_stylebox_override("hover", hover)
	var disabled := normal.duplicate() as StyleBoxFlat
	disabled.bg_color = Color("#b5a48c")
	button.add_theme_stylebox_override("disabled", disabled)
	button.add_theme_color_override("font_color", Color("#fff1cc"))
	button.add_theme_color_override("font_hover_color", Color("#fff8e6"))
	button.pressed.connect(callback)
	add_child(button)
	return button


func _start_game() -> void:
	get_tree().change_scene_to_file(GAME_SCENE)


func _show_save_notice() -> void:
	notice = "SAVING ARRIVES IN A LATER MILESTONE"
	queue_redraw()


func _show_settings() -> void:
	notice = "MILESTONE 1: KEYBOARD + TOUCH CONTROLS"
	queue_redraw()


func _show_credits() -> void:
	notice = "MADE WITH GODOT 4  |  LITTLE CAFE STORIES"
	queue_redraw()
