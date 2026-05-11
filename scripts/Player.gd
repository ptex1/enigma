extends CharacterBody2D

signal interact_requested

@export var speed: float = 180.0
var can_move: bool = true
var last_direction: String = "down"
var animated_sprite: AnimatedSprite2D

func _ready() -> void:
	animated_sprite = AnimatedSprite2D.new()
	animated_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	animated_sprite.centered = true
	animated_sprite.position = Vector2(0, -12)
	animated_sprite.scale = Vector2.ONE * 0.50
	animated_sprite.sprite_frames = _make_frames()
	animated_sprite.play("down")
	add_child(animated_sprite)

func _physics_process(_delta: float) -> void:
	if not can_move:
		velocity = Vector2.ZERO
		_update_idle_frame()
		return

	var input_vector: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_vector * speed
	move_and_slide()
	_update_animation(input_vector)

	if Input.is_action_just_pressed("interact"):
		interact_requested.emit()

func _update_animation(input_vector: Vector2) -> void:
	if input_vector == Vector2.ZERO:
		_update_idle_frame()
		return

	if absf(input_vector.x) > absf(input_vector.y):
		last_direction = "left" if input_vector.x > 0.0 else "right"
	else:
		last_direction = "down" if input_vector.y > 0.0 else "up"

	if animated_sprite.animation != last_direction:
		animated_sprite.play(last_direction)
	if not animated_sprite.is_playing():
		animated_sprite.play(last_direction)

func _update_idle_frame() -> void:
	if animated_sprite.animation != last_direction:
		animated_sprite.play(last_direction)
	animated_sprite.stop()
	animated_sprite.frame = 1

func _make_frames() -> SpriteFrames:
	var frames: SpriteFrames = SpriteFrames.new()
	for dir_name in ["down", "left", "right", "up"]:
		frames.add_animation(dir_name)
		frames.set_animation_loop(dir_name, true)
		frames.set_animation_speed(dir_name, 6.0)
		for i in range(3):
			var path: String = "res://assets/player/%s_%d.png" % [dir_name, i]
			frames.add_frame(dir_name, load(path) as Texture2D)
	return frames
