extends Control

signal movement_changed(direction: Vector2)
signal interaction_requested
signal pause_requested
signal menu_requested

const JOYSTICK_CENTER := Vector2(45, 136)
const JOYSTICK_RADIUS := 26.0
const INTERACT_CENTER := Vector2(282, 130)
const ACTION_CENTER := Vector2(282, 164)
const BUTTON_RADIUS := 14.0
const PAUSE_RECT := Rect2(285, 6, 28, 16)

var joystick_touch := -99
var joystick_vector := Vector2.ZERO
var message_title := ""
var message_text := ""
var hint := ""
var message_visible := false
var paused := false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	mouse_filter = Control.MOUSE_FILTER_STOP
	focus_mode = Control.FOCUS_ALL
	queue_redraw()


func set_hint(text: String) -> void:
	hint = text
	message_visible = false
	queue_redraw()


func show_message(title: String, text: String) -> void:
	message_title = title
	message_text = text
	message_visible = true
	queue_redraw()


func set_paused(value: bool) -> void:
	paused = value
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(5, 5, 67, 16), Color("#59483f"))
	draw_rect(Rect2(7, 7, 63, 12), Color("#f3e4bf"))
	draw_string(ThemeDB.fallback_font, Vector2(11, 16), "DAY 1   9:00 AM", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("#59483f"))

	if message_visible:
		draw_rect(Rect2(72, 121, 177, 49), Color("#59483f"))
		draw_rect(Rect2(75, 124, 171, 43), Color("#fff1cc"))
		draw_rect(Rect2(78, 127, 165, 9), Color("#d88968"))
		draw_string(ThemeDB.fallback_font, Vector2(82, 135), message_title.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 158, 7, Color("#fff4db"))
		_draw_wrapped_message(message_text)
	elif not hint.is_empty():
		draw_rect(Rect2(83, 156, 154, 14), Color("#59483f"))
		draw_rect(Rect2(85, 158, 150, 10), Color("#fff1cc"))
		draw_string(ThemeDB.fallback_font, Vector2(88, 166), hint, HORIZONTAL_ALIGNMENT_LEFT, 144, 6, Color("#59483f"))

	draw_rect(PAUSE_RECT, Color("#59483f"))
	draw_rect(Rect2(287, 8, 24, 12), Color("#f3e4bf"))
	draw_string(ThemeDB.fallback_font, Vector2(290, 17), "II", HORIZONTAL_ALIGNMENT_LEFT, -1, 8, Color("#59483f"))

	draw_circle(JOYSTICK_CENTER, JOYSTICK_RADIUS, Color(0.25, 0.22, 0.23, 0.64))
	draw_arc(JOYSTICK_CENTER, JOYSTICK_RADIUS, 0.0, TAU, 24, Color("#f3e4bf"), 2.0)
	draw_circle(JOYSTICK_CENTER + joystick_vector * 16.0, 10.0, Color("#f3d99e"))
	_draw_action_button(INTERACT_CENTER, "A")
	_draw_action_button(ACTION_CENTER, "B")

	if paused:
		draw_rect(Rect2(0, 0, 320, 180), Color(0.13, 0.1, 0.16, 0.78))
		draw_rect(Rect2(88, 46, 144, 91), Color("#59483f"))
		draw_rect(Rect2(92, 50, 136, 83), Color("#fff1cc"))
		draw_string(ThemeDB.fallback_font, Vector2(134, 67), "PAUSED", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#765043"))
		draw_string(ThemeDB.fallback_font, Vector2(106, 85), "TAP RESUME OR ESC", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("#765043"))
		_draw_pause_button(Rect2(103, 95, 114, 15), "RESUME")
		_draw_pause_button(Rect2(103, 114, 114, 15), "MAIN MENU")


func _draw_wrapped_message(text: String) -> void:
	var words := text.split(" ")
	var line := ""
	var line_y := 147
	for word in words:
		var candidate := word if line.is_empty() else line + " " + word
		if candidate.length() > 37:
			draw_string(ThemeDB.fallback_font, Vector2(80, line_y), line, HORIZONTAL_ALIGNMENT_LEFT, 160, 7, Color("#59483f"))
			line = word
			line_y += 9
		else:
			line = candidate
	draw_string(ThemeDB.fallback_font, Vector2(80, line_y), line, HORIZONTAL_ALIGNMENT_LEFT, 160, 7, Color("#59483f"))


func _draw_action_button(center: Vector2, label: String) -> void:
	draw_circle(center, BUTTON_RADIUS, Color("#59483f"))
	draw_circle(center, BUTTON_RADIUS - 2, Color("#efc27e"))
	draw_string(ThemeDB.fallback_font, center + Vector2(-3, 3), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#59483f"))


func _draw_pause_button(rect: Rect2, text: String) -> void:
	draw_rect(rect, Color("#d88968"))
	draw_rect(Rect2(rect.position.x + 1, rect.position.y + 1, rect.size.x - 2, rect.size.y - 2), Color("#f3d99e"))
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(0, 10), text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 7, Color("#59483f"))


func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.pressed:
			_pointer_down(touch.position, touch.index)
		else:
			_pointer_up(touch.index)
		accept_event()
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		if drag.index == joystick_touch:
			_update_joystick(drag.position)
		accept_event()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_button := event as InputEventMouseButton
		if mouse_button.pressed:
			_pointer_down(mouse_button.position, -1)
		else:
			_pointer_up(-1)
		accept_event()
	elif event is InputEventMouseMotion and joystick_touch == -1:
		var mouse_motion := event as InputEventMouseMotion
		_update_joystick(mouse_motion.position)


func _pointer_down(position: Vector2, pointer_id: int) -> void:
	if paused:
		if Rect2(103, 95, 114, 15).has_point(position):
			pause_requested.emit()
		elif Rect2(103, 114, 114, 15).has_point(position):
			menu_requested.emit()
		else:
			pause_requested.emit()
		return
	if PAUSE_RECT.has_point(position):
		pause_requested.emit()
	elif position.distance_to(INTERACT_CENTER) <= BUTTON_RADIUS + 4.0:
		interaction_requested.emit()
	elif position.distance_to(ACTION_CENTER) <= BUTTON_RADIUS + 4.0:
		interaction_requested.emit()
	elif position.x < 82 and position.y > 93:
		joystick_touch = pointer_id
		_update_joystick(position)


func _pointer_up(pointer_id: int) -> void:
	if joystick_touch == pointer_id:
		joystick_touch = -99
		joystick_vector = Vector2.ZERO
		movement_changed.emit(Vector2.ZERO)
		queue_redraw()


func _update_joystick(position: Vector2) -> void:
	joystick_vector = (position - JOYSTICK_CENTER).limit_length(JOYSTICK_RADIUS) / JOYSTICK_RADIUS
	movement_changed.emit(joystick_vector)
	queue_redraw()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		pause_requested.emit()
		get_viewport().set_input_as_handled()
