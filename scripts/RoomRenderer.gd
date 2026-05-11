extends Node2D

const ORIGIN: Vector2 = Vector2(388, 170)
const WORLD_SIZE: Vector2 = Vector2(1144, 792)

var room: Dictionary = {}
var background_sprite: Sprite2D
var backgrounds: Dictionary = {
	"mirror": load("res://assets/backgrounds/room1_study.png"),
	"infirmary": load("res://assets/backgrounds/room2_infirmary.png"),
	"clocks": load("res://assets/backgrounds/room3_clocks.png"),
	"trial": load("res://assets/backgrounds/room4_trial.png"),
	"archive": load("res://assets/backgrounds/room5_archive.png")
}

func _ready() -> void:
	background_sprite = Sprite2D.new()
	background_sprite.centered = true
	add_child(background_sprite)
	queue_redraw()

func set_room(new_room: Dictionary) -> void:
	room = new_room
	var key: String = str(room.get("key", ""))
	if backgrounds.has(key):
		background_sprite.texture = backgrounds[key] as Texture2D
	else:
		background_sprite.texture = null

	if background_sprite.texture != null:
		background_sprite.position = ORIGIN + WORLD_SIZE / 2.0
		var tex_size: Vector2 = Vector2(background_sprite.texture.get_size())
		background_sprite.scale = Vector2(WORLD_SIZE.x / tex_size.x, WORLD_SIZE.y / tex_size.y)
	queue_redraw()

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, get_viewport_rect().size), Color("#05090c"), true)
	var map_rect: Rect2 = Rect2(ORIGIN, WORLD_SIZE)
	draw_rect(map_rect.grow(14), Color("#08151a"), true)
	draw_rect(map_rect.grow(14), Color("#1dd4c8"), false, 2.0)
	draw_rect(map_rect.grow(4), Color("#0d2229"), false, 2.0)
