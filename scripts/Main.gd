extends Node2D

const TILE: int = 88
const GRID_W: int = 13
const GRID_H: int = 9
const ORIGIN: Vector2 = Vector2(388, 170)
const WORLD_SIZE: Vector2 = Vector2(GRID_W * TILE, GRID_H * TILE)
const WORLD_RECT: Rect2 = Rect2(ORIGIN, WORLD_SIZE)

const RoomRendererScript := preload("res://scripts/RoomRenderer.gd")
const PlayerScript := preload("res://scripts/Player.gd")
const InteractableScript := preload("res://scripts/Interactable.gd")

var room_index: int = 0
var rooms: Array[Dictionary] = [
	{
		"key": "mirror",
		"name": "Estudo do Espelho",
		"answer": "ROSTO",
		"question": "O que a sala tenta esconder atrás da reflexão?",
		"intro": "Sala 1: Estudo do Espelho. Investigue livros, retrato, espelho e cofre. A saída aceita uma palavra.",
		"spawn": Vector2i(6, 6),
		"objects": [
			{"short": "ESP", "label": "Espelho", "type": "mirror", "pos": Vector2i(2, 5), "text": "O espelho não reflete o corpo do jogador. Ele reflete apenas palavras, sempre invertidas.", "texture_path": "res://assets/objects/mirror.png", "scale": 0.36},
			{"short": "LIV", "label": "Estante de livros", "type": "book", "pos": Vector2i(4, 3), "text": "Entre os livros há uma frase sublinhada: 'A máscara mente; o que existe por baixo responde.'", "texture_path": "res://assets/objects/bookshelf.png", "scale": 0.40},
			{"short": "MES", "label": "Mesa", "type": "book", "pos": Vector2i(5, 4), "text": "Sobre a mesa há papéis com a anotação: 'Confie no que o reflexo esconde, não no que exibe.'", "texture_path": "res://assets/objects/desk.png", "scale": 0.36},
			{"short": "RET", "label": "Retrato", "type": "photo", "pos": Vector2i(10, 3), "text": "O retrato mostra uma pessoa sem expressão. A placa diz: 'Sem a máscara, resta aquilo que olha de volta.'", "texture_path": "res://assets/objects/portrait.png", "scale": 0.30},
			{"short": "COF", "label": "Cofre", "type": "safe", "pos": Vector2i(10, 6), "text": "O cofre tem quatro letras gravadas e um símbolo de olho. Parece esperar a palavra final da sala.", "texture_path": "res://assets/objects/safe.png", "scale": 0.30},
			{"short": "TERM", "label": "Terminal da porta", "type": "terminal", "pos": Vector2i(6, 7), "texture_path": "res://assets/objects/control_panel.png", "scale": 0.32}
		]
	},
	{
		"key": "infirmary",
		"name": "Enfermaria",
		"answer": "PRATA",
		"question": "Qual a substância certa?",
		"intro": "Sala 2: Enfermaria. Nomes antigos, pesos e um prontuário apontam para uma substância.",
		"spawn": Vector2i(6, 7),
		"objects": [
			{"short": "ARM", "label": "Armário de remédios", "type": "medicine", "pos": Vector2i(2, 3), "text": "Frascos: AURUM, FERRUM, ARGENTUM, CUPRUM. Todos parecem remédios, mas os nomes são antigos.", "texture_path": "res://assets/objects/medicine.png", "scale": 0.36},
			{"short": "PRON", "label": "Prontuário", "type": "book", "pos": Vector2i(4, 3), "text": "Paciente 47. Observação: 'Nomes mentem. Números lembram. A dose correta é a do metal 47.'", "texture_path": "res://assets/objects/clipboard.png", "scale": 0.34},
			{"short": "BAL", "label": "Balança", "type": "clue", "pos": Vector2i(6, 3), "text": "A balança mostra: AURUM = 79, FERRUM = 26, ARGENTUM = 47, CUPRUM = 29.", "texture_path": "res://assets/objects/scale.png", "scale": 0.32},
			{"short": "LEI", "label": "Leito", "type": "clue", "pos": Vector2i(2, 6), "text": "O leito parece ter sido usado recentemente. Um lençol tem o número 47 bordado.", "texture_path": "res://assets/objects/bed.png", "scale": 0.38},
			{"short": "PIA", "label": "Pia", "type": "clue", "pos": Vector2i(10, 3), "text": "Na pia, alguém riscou: 'O nome comum abre a porta.'", "texture_path": "res://assets/objects/sink.png", "scale": 0.32},
			{"short": "TERM", "label": "Terminal da porta", "type": "terminal", "pos": Vector2i(10, 7), "texture_path": "res://assets/objects/computer_terminal.png", "scale": 0.34}
		]
	},
	{
		"key": "clocks",
		"name": "Galeria dos Relógios",
		"answer": "NORTE",
		"question": "Que direção completa a sequência?",
		"intro": "Sala 3: Galeria dos Relógios. Horas e direções formam uma sequência incompleta.",
		"spawn": Vector2i(6, 7),
		"objects": [
			{"short": "3H", "label": "Relógio das 3", "type": "clock", "pos": Vector2i(3, 3), "text": "O relógio marca 3:00. A inscrição diz: 'Eu falo primeiro.'", "texture_path": "res://assets/objects/grandfather_clock.png", "scale": 0.34},
			{"short": "6H", "label": "Relógio das 6", "type": "clock", "pos": Vector2i(6, 2), "text": "O relógio marca 6:00. A inscrição diz: 'Eu respondo em segundo.'", "texture_path": "res://assets/objects/wall_clock.png", "scale": 0.22},
			{"short": "9H", "label": "Relógio das 9", "type": "clock", "pos": Vector2i(9, 3), "text": "O relógio marca 9:00. A inscrição diz: 'Eu nego em terceiro.'", "texture_path": "res://assets/objects/cuckoo_clock.png", "scale": 0.34},
			{"short": "CX", "label": "Caixa de música", "type": "clue", "pos": Vector2i(4, 6), "text": "A caixa toca uma melodia curta. Uma voz metálica diz: 'Transforme tempo em direção.'", "texture_path": "res://assets/objects/music_box.png", "scale": 0.34},
			{"short": "TERM", "label": "Terminal da porta", "type": "terminal", "pos": Vector2i(10, 6), "texture_path": "res://assets/objects/control_panel.png", "scale": 0.22}
		]
	},
	{
		"key": "trial",
		"name": "Câmara do Julgamento",
		"answer": "NARCISO",
		"question": "Qual estátua fala a verdade?",
		"intro": "Sala 4: Somente uma estátua fala a verdade.",
		"spawn": Vector2i(6, 6),
		"objects": [
			{"short": "A", "label": "Narciso", "type": "statue", "pos": Vector2i(4, 3), "text": "'Andros está mentindo.'", "texture_path": "res://assets/objects/statue1.png", "scale": 0.42, "rotation_degrees": 0.0},
			{"short": "B", "label": "Minerva", "type": "statue", "pos": Vector2i(9, 3), "text": "'A Perséfone fala a verdade.'", "texture_path": "res://assets/objects/statue2.png", "scale": 0.42, "rotation_degrees": 0.0},
			{"short": "C", "label": "Perséfone", "type": "statue", "pos": Vector2i(4, 6), "text": "'O Narciso está mentindo.'", "texture_path": "res://assets/objects/statue3.png", "scale": 0.42, "rotation_degrees": 0.0},
			{"short": "D", "label": "Andros", "type": "statue", "pos": Vector2i(9, 6), "text": "'Somente eu falo a verdade.'", "texture_path": "res://assets/objects/statue4.png", "scale": 0.42, "rotation_degrees": 0.0},
			{"short": "PLA", "label": "Placa central", "type": "book", "pos": Vector2i(6, 5), "text": "A placa diz: 'A verdade não entrega a saída; ela aponta para quem entrega.'", "texture_path": "res://assets/objects/plaque.png", "scale": 0.40},
			{"short": "TERM", "label": "Terminal do julgamento", "type": "terminal", "pos": Vector2i(6, 7), "texture_path": "res://assets/objects/control_panel.png", "scale": 0.32}
		]
	},
	{
		"key": "archive",
		"name": "Arquivo dos Nomes",
		"answer": "FUGIR",
		"question": "Quem está nos quartos sempre busca...",
		"intro": "Sala 5: Arquivo dos Nomes. O último terminal não pergunta por um objeto, mas pelo sentido de todos os enigmas.",
		"spawn": Vector2i(6, 6),
		"objects": [
			{"short": "PC", "label": "Computador antigo", "type": "clue", "pos": Vector2i(3, 6), "text": "O computador lista as salas concluídas: ROSTO, PRATA, NORTE, FOGO. Embaixo: 'Tudo isso existe para uma única ação.'", "texture_path": "res://assets/objects/old_pc.png", "scale": 0.34},
			{"short": "ARQ", "label": "Arquivos", "type": "book", "pos": Vector2i(10, 3), "text": "Uma pasta diz: 'Ninguém vence uma sala. A pessoa apenas escapa dela.'", "texture_path": "res://assets/objects/file_shelf.png", "scale": 0.36},
			{"short": "FOT", "label": "Fotos na parede", "type": "photo", "pos": Vector2i(7, 3), "text": "As fotos mostram portas abrindo, uma a uma. No verso de uma delas: 'A palavra final é uma ação.'", "texture_path": "res://assets/objects/photo_board.png", "scale": 0.38},
			{"short": "GRAV", "label": "Gravador", "type": "clue", "pos": Vector2i(10, 6), "text": "O gravador repete: 'Se todas as respostas abrem portas, o objetivo nunca foi ficar.'", "texture_path": "res://assets/objects/reel_machine.png", "scale": 0.32},
			{"short": "MESA", "label": "Mesa de trabalho", "type": "book", "pos": Vector2i(4, 5), "text": "A mesa está coberta de notas e dossiês. Uma frase aparece várias vezes: 'A saída é um verbo.'", "texture_path": "res://assets/objects/archive_desk.png", "scale": 0.38},
			{"short": "TERM", "label": "Terminal final", "type": "terminal", "pos": Vector2i(6, 7), "texture_path": "res://assets/objects/computer_terminal.png", "scale": 0.34}
		]
	}
]

var renderer: Node2D
var world: Node2D
var player: CharacterBody2D
var hud_label: Label
var help_label: Label
var dialog_panel: PanelContainer
var dialog_label: Label
var dialog_button: Button
var terminal_panel: PanelContainer
var terminal_question_label: Label
var answer_input: LineEdit
var feedback_label: Label
var pending_dialog_text: String = ""
var end_canvas: CanvasLayer
var end_screen: Control
var end_title_label: Label
var end_credit_label: Label
var end_sequence_active: bool = false

func _ready() -> void:
	_register_input_actions()
	_create_world()
	_create_ui()
	load_room(0)
	_show_dialog(str(rooms[room_index]["intro"]))

func _unhandled_input(event: InputEvent) -> void:
	if end_sequence_active:
		get_viewport().set_input_as_handled()
		return

	if dialog_panel != null and dialog_panel.visible and event.is_action_pressed("ui_accept"):
		_hide_dialog()
		get_viewport().set_input_as_handled()

	if terminal_panel != null and terminal_panel.visible and event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			_hide_terminal()
			get_viewport().set_input_as_handled()

func _register_input_actions() -> void:
	_add_action_keys("move_up", [KEY_W, KEY_UP])
	_add_action_keys("move_down", [KEY_S, KEY_DOWN])
	_add_action_keys("move_left", [KEY_A, KEY_LEFT])
	_add_action_keys("move_right", [KEY_D, KEY_RIGHT])
	_add_action_keys("interact", [KEY_E, KEY_SPACE])
	if not InputMap.has_action("ui_accept"):
		InputMap.add_action("ui_accept")
		_add_key_to_action("ui_accept", KEY_ENTER)
		_add_key_to_action("ui_accept", KEY_KP_ENTER)

func _add_action_keys(action_name: String, keys: Array) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	for key in keys:
		_add_key_to_action(action_name, key)

func _add_key_to_action(action_name: String, keycode: int) -> void:
	var ev: InputEventKey = InputEventKey.new()
	ev.physical_keycode = keycode
	InputMap.action_add_event(action_name, ev)

func _create_world() -> void:
	renderer = RoomRendererScript.new()
	add_child(renderer)

	world = Node2D.new()
	world.y_sort_enabled = true
	add_child(world)


	player = PlayerScript.new()
	player.name = "Player"
	var collision: CollisionShape2D = CollisionShape2D.new()
	var shape: CapsuleShape2D = CapsuleShape2D.new()
	shape.radius = 9.0
	shape.height = 24.0
	collision.shape = shape
	collision.position = Vector2(0, 16)
	player.add_child(collision)
	world.add_child(player)
	player.interact_requested.connect(_try_interact)

func _create_ui() -> void:
	var canvas: CanvasLayer = CanvasLayer.new()
	add_child(canvas)

	hud_label = Label.new()
	hud_label.position = Vector2(24, 18)
	hud_label.size = Vector2(760, 60)
	hud_label.add_theme_font_size_override("font_size", 22)
	hud_label.add_theme_color_override("font_color", Color("#32f6e6"))
	canvas.add_child(hud_label)

	help_label = Label.new()
	help_label.position = Vector2(24, 52)
	help_label.size = Vector2(1200, 40)
	help_label.text = "WASD/setas: mover  |  E ou Espaço: interagir  |  Enter: confirmar diálogo  |  Esc: fechar terminal"
	help_label.add_theme_font_size_override("font_size", 15)
	help_label.add_theme_color_override("font_color", Color("#b7d8d6"))
	canvas.add_child(help_label)

	_create_dialog_ui(canvas)
	_create_terminal_ui(canvas)
	_create_end_ui()

func _create_dialog_ui(canvas: CanvasLayer) -> void:
	dialog_panel = PanelContainer.new()
	dialog_panel.anchor_left = 0.10
	dialog_panel.anchor_top = 0.72
	dialog_panel.anchor_right = 0.90
	dialog_panel.anchor_bottom = 0.96
	dialog_panel.add_theme_stylebox_override("panel", _make_panel_style(Color("#071115dd"), Color("#2eeadf")))
	dialog_panel.visible = false
	canvas.add_child(dialog_panel)

	var box: VBoxContainer = VBoxContainer.new()
	box.custom_minimum_size = Vector2(900, 140)
	dialog_panel.add_child(box)

	dialog_label = Label.new()
	dialog_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialog_label.add_theme_font_size_override("font_size", 21)
	dialog_label.add_theme_color_override("font_color", Color("#e7fffb"))
	box.add_child(dialog_label)

	dialog_button = Button.new()
	dialog_button.text = "OK"
	dialog_button.custom_minimum_size = Vector2(120, 36)
	dialog_button.pressed.connect(_hide_dialog)
	box.add_child(dialog_button)

func _create_terminal_ui(canvas: CanvasLayer) -> void:
	terminal_panel = PanelContainer.new()
	terminal_panel.anchor_left = 0.30
	terminal_panel.anchor_top = 0.25
	terminal_panel.anchor_right = 0.70
	terminal_panel.anchor_bottom = 0.68
	terminal_panel.add_theme_stylebox_override("panel", _make_panel_style(Color("#040b0edd"), Color("#32f6e6")))
	terminal_panel.visible = false
	canvas.add_child(terminal_panel)

	var box: VBoxContainer = VBoxContainer.new()
	box.custom_minimum_size = Vector2(470, 260)
	terminal_panel.add_child(box)

	var title: Label = Label.new()
	title.text = "TERMINAL DE RESPOSTA"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 24)
	title.add_theme_color_override("font_color", Color("#32f6e6"))
	box.add_child(title)

	terminal_question_label = Label.new()
	terminal_question_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	terminal_question_label.add_theme_font_size_override("font_size", 18)
	terminal_question_label.add_theme_color_override("font_color", Color("#d8fffb"))
	box.add_child(terminal_question_label)

	answer_input = LineEdit.new()
	answer_input.placeholder_text = "Digite a palavra final..."
	answer_input.alignment = HORIZONTAL_ALIGNMENT_CENTER
	answer_input.add_theme_font_size_override("font_size", 24)
	answer_input.text_submitted.connect(_submit_terminal_from_text)
	box.add_child(answer_input)

	var button_row: HBoxContainer = HBoxContainer.new()
	box.add_child(button_row)

	var submit_button: Button = Button.new()
	submit_button.text = "Enviar"
	submit_button.custom_minimum_size = Vector2(160, 38)
	submit_button.pressed.connect(_submit_terminal)
	button_row.add_child(submit_button)

	var close_button: Button = Button.new()
	close_button.text = "Fechar"
	close_button.custom_minimum_size = Vector2(160, 38)
	close_button.pressed.connect(_hide_terminal)
	button_row.add_child(close_button)

	feedback_label = Label.new()
	feedback_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	feedback_label.add_theme_font_size_override("font_size", 16)
	feedback_label.add_theme_color_override("font_color", Color("#ffdf9e"))
	box.add_child(feedback_label)

func _create_end_ui() -> void:
	end_canvas = CanvasLayer.new()
	end_canvas.layer = 10
	add_child(end_canvas)

	end_screen = Control.new()
	end_screen.set_anchors_preset(Control.PRESET_FULL_RECT)
	end_screen.visible = false
	end_canvas.add_child(end_screen)

	var bg: TextureRect = TextureRect.new()
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.texture = load("res://assets/backgrounds/room5_archive.png") as Texture2D
	bg.modulate = Color(1, 1, 1, 0.96)
	end_screen.add_child(bg)

	var overlay: ColorRect = ColorRect.new()
	overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.color = Color(0.02, 0.05, 0.07, 0.76)
	end_screen.add_child(overlay)

	var frame: PanelContainer = PanelContainer.new()
	frame.anchor_left = 0.18
	frame.anchor_top = 0.18
	frame.anchor_right = 0.82
	frame.anchor_bottom = 0.82
	frame.add_theme_stylebox_override("panel", _make_panel_style(Color("#071115cc"), Color("#2eeadf")))
	end_screen.add_child(frame)

	var vbox: VBoxContainer = VBoxContainer.new()
	vbox.set_anchors_preset(Control.PRESET_FULL_RECT)
	vbox.alignment = BoxContainer.ALIGNMENT_CENTER
	vbox.add_theme_constant_override("separation", 24)
	frame.add_child(vbox)

	var spacer_top: Control = Control.new()
	spacer_top.custom_minimum_size = Vector2(0, 60)
	vbox.add_child(spacer_top)

	end_title_label = Label.new()
	end_title_label.text = "VOCÊ ESCAPOU"
	end_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	end_title_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	end_title_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	end_title_label.add_theme_font_size_override("font_size", 54)
	end_title_label.add_theme_color_override("font_color", Color("#e7fffb"))
	vbox.add_child(end_title_label)

	var subtitle: Label = Label.new()
	subtitle.text = "As cinco travas responderam.
A instalação finalmente liberou a saída."
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	subtitle.add_theme_font_size_override("font_size", 24)
	subtitle.add_theme_color_override("font_color", Color("#b7d8d6"))
	vbox.add_child(subtitle)

	end_credit_label = Label.new()
	end_credit_label.text = "feito por: Maico da Silva Corrêa e Pedro Teixeira Ávila"
	end_credit_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	end_credit_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	end_credit_label.add_theme_font_size_override("font_size", 28)
	end_credit_label.add_theme_color_override("font_color", Color("#32f6e6"))
	end_credit_label.visible = false
	vbox.add_child(end_credit_label)

	var spacer_bottom: Control = Control.new()
	spacer_bottom.custom_minimum_size = Vector2(0, 60)
	vbox.add_child(spacer_bottom)

func _start_end_sequence() -> void:
	if end_sequence_active:
		return
	end_sequence_active = true
	player.can_move = false
	dialog_panel.visible = false
	terminal_panel.visible = false
	hud_label.visible = false
	help_label.visible = false
	end_screen.visible = true
	end_credit_label.visible = false
	_call_end_sequence()

func _call_end_sequence() -> void:
	await get_tree().create_timer(5.0).timeout
	if not is_inside_tree():
		return
	end_credit_label.visible = true
	await get_tree().create_timer(5.0).timeout
	if not is_inside_tree():
		return
	get_tree().quit()

func _make_panel_style(bg: Color, border: Color) -> StyleBoxFlat:
	var style: StyleBoxFlat = StyleBoxFlat.new()
	style.bg_color = bg
	style.border_color = border
	style.set_border_width_all(2)
	style.set_corner_radius_all(8)
	style.content_margin_left = 18
	style.content_margin_right = 18
	style.content_margin_top = 16
	style.content_margin_bottom = 16
	return style

func load_room(index: int) -> void:
	room_index = index
	_clear_group("room_object")
	_clear_group("room_boundary")

	var room: Dictionary = rooms[room_index]
	renderer.call("set_room", room)
	_create_boundaries()
	player.position = _tile_to_world(room.get("spawn", Vector2i(6, 7)))

	for object_variant in room["objects"]:
		var object_data: Dictionary = object_variant
		var obj: StaticBody2D = InteractableScript.new()
		obj.name = str(object_data.get("label", "Objeto"))
		obj.setup(object_data)
		var object_pos: Vector2i = object_data["pos"]
		obj.position = _tile_to_world(object_pos)
		world.add_child(obj)
		obj.interacted.connect(_on_object_interacted)

	_update_hud()

func _clear_group(group_name: String) -> void:
	for node in get_tree().get_nodes_in_group(group_name):
		if is_instance_valid(node):
			node.queue_free()

func _create_boundaries() -> void:
	var walk_rect: Rect2 = _get_walk_rect(str(rooms[room_index].get("key", "")))
	var bounds: Array[Rect2] = [
		Rect2(Vector2(WORLD_RECT.position.x - 200.0, WORLD_RECT.position.y - 200.0), Vector2(WORLD_RECT.size.x + 400.0, walk_rect.position.y - WORLD_RECT.position.y + 200.0)),
		Rect2(Vector2(WORLD_RECT.position.x - 200.0, walk_rect.position.y + walk_rect.size.y), Vector2(WORLD_RECT.size.x + 400.0, WORLD_RECT.position.y + WORLD_RECT.size.y - (walk_rect.position.y + walk_rect.size.y) + 200.0)),
		Rect2(Vector2(WORLD_RECT.position.x - 200.0, walk_rect.position.y), Vector2(walk_rect.position.x - WORLD_RECT.position.x + 200.0, walk_rect.size.y)),
		Rect2(Vector2(walk_rect.position.x + walk_rect.size.x, walk_rect.position.y), Vector2(WORLD_RECT.position.x + WORLD_RECT.size.x - (walk_rect.position.x + walk_rect.size.x) + 200.0, walk_rect.size.y))
	]
	for r in bounds:
		_add_boundary(r)

func _get_walk_rect(room_key: String) -> Rect2:
	match room_key:
		"mirror":
			return Rect2(ORIGIN + Vector2(120, 230), Vector2(WORLD_SIZE.x - 240, WORLD_SIZE.y - 320))
		"infirmary":
			return Rect2(ORIGIN + Vector2(118, 210), Vector2(WORLD_SIZE.x - 236, WORLD_SIZE.y - 320))
		"clocks":
			return Rect2(ORIGIN + Vector2(110, 210), Vector2(WORLD_SIZE.x - 220, WORLD_SIZE.y - 280))
		"trial":
			return Rect2(ORIGIN + Vector2(130, 198), Vector2(WORLD_SIZE.x - 260, WORLD_SIZE.y - 300))
		"archive":
			return Rect2(ORIGIN + Vector2(120, 180), Vector2(WORLD_SIZE.x - 240, WORLD_SIZE.y - 276))
		_:
			return Rect2(ORIGIN + Vector2(120, 180), Vector2(WORLD_SIZE.x - 240, WORLD_SIZE.y - 280))

func _add_boundary(r: Rect2) -> void:
	var wall: StaticBody2D = StaticBody2D.new()
	wall.add_to_group("room_boundary")
	var shape: CollisionShape2D = CollisionShape2D.new()
	var rect: RectangleShape2D = RectangleShape2D.new()
	rect.size = r.size
	shape.shape = rect
	shape.position = r.position + r.size / 2.0
	wall.add_child(shape)
	add_child(wall)

func _tile_to_world(tile: Vector2i) -> Vector2:
	return ORIGIN + Vector2(tile.x * TILE + TILE / 2, tile.y * TILE + TILE / 2)

func _update_hud() -> void:
	var room: Dictionary = rooms[room_index]
	hud_label.text = "ENIGMA LOCK  |  Sala %d/5 — %s" % [room_index + 1, room["name"]]

func _try_interact() -> void:
	if end_sequence_active or dialog_panel.visible or terminal_panel.visible:
		return

	var nearest: Node2D = null
	var best_distance: float = 99999.0
	for node in get_tree().get_nodes_in_group("interactable"):
		if not is_instance_valid(node):
			continue
		if node.is_queued_for_deletion():
			continue
		if node is Node2D:
			var candidate: Node2D = node as Node2D
			var dist: float = player.global_position.distance_to(candidate.global_position)
			if dist < best_distance:
				best_distance = dist
				nearest = candidate

	if nearest != null and best_distance <= 110.0:
		nearest.call("activate")
	else:
		_show_dialog("Nada interessante ao alcance. Chegue mais perto de um objeto e pressione E.")

func _on_object_interacted(data: Dictionary) -> void:
	if data.get("type", "") == "terminal" and not data.has("text"):
		_show_terminal()
		return

	if data.get("type", "") == "terminal" and data.has("text"):
		_show_dialog(str(data["text"]) + "\n\nEste também parece aceitar a resposta final da sala.")
		return

	_show_dialog("%s\n\n%s" % [data.get("label", "Objeto"), data.get("text", "Nada de especial.")])

func _show_dialog(text: String) -> void:
	if end_sequence_active:
		return
	dialog_label.text = text
	dialog_panel.visible = true
	player.can_move = false
	dialog_button.grab_focus()

func _hide_dialog() -> void:
	dialog_panel.visible = false

	if pending_dialog_text != "":
		var next_text: String = pending_dialog_text
		pending_dialog_text = ""
		_show_dialog(next_text)
		return

	if not terminal_panel.visible:
		player.can_move = true

func _show_terminal() -> void:
	if end_sequence_active:
		return
	var room: Dictionary = rooms[room_index]
	terminal_question_label.text = "Sala %d — %s\n%s" % [room_index + 1, room["name"], room["question"]]
	feedback_label.text = ""
	answer_input.text = ""
	terminal_panel.visible = true
	player.can_move = false
	answer_input.grab_focus()

func _hide_terminal() -> void:
	terminal_panel.visible = false
	player.can_move = true

func _submit_terminal_from_text(_new_text: String) -> void:
	_submit_terminal()

func _submit_terminal() -> void:
	var room: Dictionary = rooms[room_index]
	var typed: String = _normalize_answer(answer_input.text)
	var expected: String = _normalize_answer(str(room["answer"]))

	if typed == expected:
		_hide_terminal()
		if room_index == rooms.size() - 1:
			_start_end_sequence()
		else:
			var solved_name: String = str(room["name"])
			var solved_answer: String = str(room["answer"])

			room_index += 1
			load_room(room_index)

			pending_dialog_text = str(rooms[room_index]["intro"])

			_show_dialog("Resposta aceita: %s.\n\n%s concluída. A próxima sala foi destravada." % [solved_answer, solved_name])
	else:
		feedback_label.text = "Resposta recusada. A sala não reagiu. Revise as pistas e tente outra palavra."
		answer_input.select_all()
		answer_input.grab_focus()

func _normalize_answer(raw: String) -> String:
	return raw.strip_edges().to_upper().replace(" ", "").replace("-", "")
