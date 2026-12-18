extends CharacterBody2D

signal interaction_requested

const MOVE_SPEED := 54.0
var touch_direction := Vector2.ZERO
var facing := Vector2.DOWN
var walk_clock := 0.0


func _physics_process(delta: float) -> void:
	var keyboard_direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction := keyboard_direction if keyboard_direction.length_squared() > 0.0 else touch_direction
	direction = direction.limit_length(1.0)
	velocity = direction * MOVE_SPEED
	if direction.length_squared() > 0.01:
		facing = direction
		walk_clock += delta * 10.0
	move_and_slide()
	queue_redraw()


func set_touch_direction(direction: Vector2) -> void:
	touch_direction = direction


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		interaction_requested.emit()


func _draw() -> void:
	var step := 1 if velocity.length_squared() > 1.0 and int(walk_clock) % 2 == 0 else 0
	draw_rect(Rect2(-5, -2, 10, 7), Color("#754d44"))
	draw_rect(Rect2(-4, -7, 8, 8), Color("#e6b38b"))
	draw_rect(Rect2(-5, -9, 10, 5), Color("#685044"))
	draw_rect(Rect2(-3, -5, 2, 2), Color("#332b35"))
	draw_rect(Rect2(2, -5, 2, 2), Color("#332b35"))
	draw_rect(Rect2(-4, 1, 8, 6), Color("#c96865"))
	draw_rect(Rect2(-4, 7 + step, 3, 3), Color("#574457"))
	draw_rect(Rect2(1, 7 - step, 3, 3), Color("#574457"))
	if absf(facing.x) > absf(facing.y):
		draw_rect(Rect2(4 if facing.x > 0 else -6, -4, 2, 3), Color("#332b35"))
