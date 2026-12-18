extends Node2D

const ROOM_SIZE := Vector2(400, 260)
const SOLID_LAYER := 1

var interactables: Array[Dictionary] = [
	{"position": Vector2(151, 78), "radius": 27.0, "name": "Espresso machine", "message": "A sturdy little espresso machine. Its first cup is still to come."},
	{"position": Vector2(300, 58), "radius": 25.0, "name": "Cafe menu", "message": "Today's menu is being written. The cafe is almost ready."},
	{"position": Vector2(200, 232), "radius": 26.0, "name": "Front door", "message": "A fresh start begins here. The cafe is not open yet."},
	{"position": Vector2(74, 144), "radius": 22.0, "name": "Window table", "message": "A sunny table for a future guest."},
	{"position": Vector2(325, 142), "radius": 22.0, "name": "Corner table", "message": "A quiet corner with room for two."}
]


func _ready() -> void:
	_build_collisions()
	queue_redraw()


func nearest_interactable(player_position: Vector2) -> Dictionary:
	var closest: Dictionary = {}
	var closest_distance := INF
	for item in interactables:
		var distance := player_position.distance_to(item.position)
		if distance <= item.radius and distance < closest_distance:
			closest = item
			closest_distance = distance
	return closest


func _build_collisions() -> void:
	_add_solid(Rect2(0, 0, 400, 52))
	_add_solid(Rect2(0, 0, 14, 260))
	_add_solid(Rect2(386, 0, 14, 260))
	_add_solid(Rect2(0, 246, 400, 14))
	_add_solid(Rect2(90, 75, 220, 22))
	_add_solid(Rect2(54, 133, 42, 22))
	_add_solid(Rect2(302, 131, 43, 22))
	_add_solid(Rect2(130, 178, 42, 21))
	_add_solid(Rect2(228, 178, 42, 21))


func _add_solid(rect: Rect2) -> void:
	var body := StaticBody2D.new()
	body.collision_layer = SOLID_LAYER
	body.collision_mask = SOLID_LAYER
	body.position = rect.position + rect.size * 0.5
	var shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = rect.size
	shape.shape = rectangle
	body.add_child(shape)
	add_child(body)


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, ROOM_SIZE), Color("#9b6951"))
	draw_rect(Rect2(14, 14, 372, 232), Color("#eedbb1"))
	draw_rect(Rect2(16, 16, 368, 35), Color("#dfc59c"))

	for x in range(18, 384, 32):
		draw_line(Vector2(x, 52), Vector2(x, 244), Color("#d8c49f"), 1.0)
	for y in range(58, 244, 16):
		draw_line(Vector2(16, y), Vector2(384, y), Color("#d8c49f"), 1.0)
	for y in range(60, 240, 32):
		for x in range(22 + (16 if int(y / 32) % 2 == 0 else 0), 380, 32):
			draw_rect(Rect2(x, y, 2, 2), Color("#c9b48e"))

	_draw_wall_details()
	_draw_counter()
	_draw_tables()
	_draw_plants()


func _draw_wall_details() -> void:
	draw_rect(Rect2(34, 26, 48, 18), Color("#6a5046"))
	draw_rect(Rect2(37, 29, 42, 12), Color("#536e59"))
	draw_line(Vector2(40, 35), Vector2(76, 35), Color("#d6c59e"), 1.0)
	draw_rect(Rect2(331, 23, 30, 21), Color("#795a4b"))
	draw_rect(Rect2(334, 26, 24, 15), Color("#fff0cc"))
	draw_rect(Rect2(338, 30, 16, 2), Color("#bc8566"))
	draw_rect(Rect2(338, 35, 12, 2), Color("#bc8566"))
	draw_rect(Rect2(176, 17, 48, 30), Color("#9e7257"))
	draw_rect(Rect2(180, 20, 40, 24), Color("#38434a"))
	draw_string(ThemeDB.fallback_font, Vector2(183, 30), "CAFE", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("#f2d89e"))
	draw_string(ThemeDB.fallback_font, Vector2(183, 39), "STORIES", HORIZONTAL_ALIGNMENT_LEFT, -1, 6, Color("#e3bf83"))
	_draw_plant(Vector2(34, 63))
	_draw_plant(Vector2(366, 63))


func _draw_counter() -> void:
	draw_rect(Rect2(90, 72, 220, 24), Color("#765343"))
	draw_rect(Rect2(94, 74, 212, 19), Color("#f6e5c4"))
	draw_rect(Rect2(94, 92, 212, 5), Color("#b77c5b"))
	for x in [104, 132, 160, 188, 216, 244, 272, 294]:
		draw_rect(Rect2(x, 77, 9, 11), Color("#dbc8a7"))
		draw_rect(Rect2(x + 2, 79, 5, 2), Color("#fff4d9"))
	draw_rect(Rect2(135, 57, 34, 15), Color("#8e6253"))
	draw_rect(Rect2(139, 51, 26, 9), Color("#c7d4ca"))
	draw_rect(Rect2(143, 53, 18, 5), Color("#879a91"))
	draw_rect(Rect2(178, 60, 15, 11), Color("#bd8059"))
	draw_rect(Rect2(180, 56, 11, 5), Color("#eed8aa"))
	draw_rect(Rect2(276, 58, 20, 13), Color("#80594c"))
	draw_rect(Rect2(279, 54, 14, 6), Color("#50666a"))
	draw_rect(Rect2(282, 50, 8, 6), Color("#e3b984"))


func _draw_tables() -> void:
	_draw_table(Vector2(74, 143), Color("#ba8968"))
	_draw_table(Vector2(323, 141), Color("#b88462"))
	_draw_table(Vector2(151, 188), Color("#c69a72"))
	_draw_table(Vector2(249, 188), Color("#c69a72"))


func _draw_table(center: Vector2, wood: Color) -> void:
	draw_rect(Rect2(center.x - 19, center.y - 7, 38, 4), Color("#765543"))
	draw_rect(Rect2(center.x - 21, center.y - 12, 42, 6), wood)
	draw_rect(Rect2(center.x - 19, center.y - 11, 38, 2), Color("#d8b188"))
	draw_rect(Rect2(center.x - 16, center.y - 3, 3, 9), Color("#765543"))
	draw_rect(Rect2(center.x + 13, center.y - 3, 3, 9), Color("#765543"))
	draw_rect(Rect2(center.x - 28, center.y + 2, 7, 10), Color("#936b54"))
	draw_rect(Rect2(center.x + 21, center.y + 2, 7, 10), Color("#936b54"))
	draw_rect(Rect2(center.x - 28, center.y + 2, 7, 2), Color("#c59b72"))
	draw_rect(Rect2(center.x + 21, center.y + 2, 7, 2), Color("#c59b72"))


func _draw_plants() -> void:
	_draw_plant(Vector2(44, 211))
	_draw_plant(Vector2(356, 211))
	draw_rect(Rect2(178, 221, 44, 24), Color("#80594c"))
	draw_rect(Rect2(181, 224, 38, 21), Color("#bc8963"))
	draw_rect(Rect2(185, 228, 30, 17), Color("#8b6653"))
	draw_rect(Rect2(209, 235, 3, 3), Color("#f0d496"))


func _draw_plant(base: Vector2) -> void:
	draw_rect(Rect2(base.x - 5, base.y + 2, 10, 8), Color("#a76750"))
	draw_rect(Rect2(base.x - 3, base.y + 1, 6, 2), Color("#dfb17c"))
	draw_rect(Rect2(base.x - 2, base.y - 7, 4, 10), Color("#557d5a"))
	draw_rect(Rect2(base.x - 8, base.y - 5, 7, 4), Color("#69945e"))
	draw_rect(Rect2(base.x + 2, base.y - 9, 7, 4), Color("#789d61"))
