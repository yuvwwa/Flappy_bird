extends CanvasLayer

@onready var game_over_text: Sprite2D = $GameOverText
@onready var menu_button: TextureButton = $MenuButton
@onready var ok_button: TextureButton = $OkButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()

	# настраиваем размеры кнопок по их текстурам
	setup_button(menu_button, Vector2(350, 420))
	setup_button(ok_button, Vector2(562, 420))

	menu_button.pressed.connect(_on_menu_button_pressed)
	ok_button.pressed.connect(_on_ok_button_pressed)


func setup_button(button: TextureButton, center_position: Vector2) -> void:
	var button_texture = button.texture_normal

	button.size = button_texture.get_size()
	button.position = center_position - button.size / 2.0

func show_screen() -> void:
	show()

func _on_ok_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")
