extends StaticBody2D

signal interacted(data: Dictionary)

var data: Dictionary = {}
var sprite_node: Sprite2D
var collision_node: CollisionShape2D

func _ready() -> void:
	add_to_group("interactable")

func setup(new_data: Dictionary) -> void:
	data = new_data
	add_to_group("room_object")

	sprite_node = Sprite2D.new()
	sprite_node.centered = true
	sprite_node.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	var texture_path: String = str(data.get("texture_path", ""))
	if texture_path != "":
		sprite_node.texture = load(texture_path) as Texture2D
	var sprite_scale: float = float(data.get("scale", 0.25)) * 1.7
	sprite_node.scale = Vector2.ONE * sprite_scale
	sprite_node.rotation_degrees = float(data.get("rotation_degrees", 0.0))
	add_child(sprite_node)

	collision_node = CollisionShape2D.new()
	var rect: RectangleShape2D = RectangleShape2D.new()
	var width: float = 24.0
	var height: float = 14.0
	var offset_y: float = 10.0
	if sprite_node.texture != null:
		var tex_size: Vector2 = Vector2(sprite_node.texture.get_size()) * sprite_scale
		width = max(20.0, tex_size.x * 0.42)
		height = max(12.0, min(28.0, tex_size.y * 0.14))
		offset_y = clamp(tex_size.y * 0.30, 10.0, 32.0)
	if data.has("collision_width"):
		width = float(data["collision_width"])
	if data.has("collision_height"):
		height = float(data["collision_height"])
	if data.has("collision_offset_y"):
		offset_y = float(data["collision_offset_y"])
	rect.size = Vector2(width, height)
	collision_node.shape = rect
	collision_node.position = Vector2(0, offset_y)
	add_child(collision_node)

	if bool(data.get("debug_label", false)):
		var label: Label = Label.new()
		label.text = str(data.get("short", "?"))
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.position = Vector2(-50, 28)
		label.size = Vector2(100, 20)
		label.add_theme_font_size_override("font_size", 10)
		label.add_theme_color_override("font_color", Color("#d6fffb"))
		add_child(label)

func activate() -> void:
	interacted.emit(data)
