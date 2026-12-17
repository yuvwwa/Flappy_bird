extends CharacterBody2D

@export var gravity: float = 1200.0
@export var flap_force: float = -400.0
@export var max_fall_speed: float = 650.0

var is_alive = true
@onready var game_over_screen = $"../GameOver"

func _physics_process(delta: float) -> void:
	if not is_alive:
		return

	velocity.y += gravity * delta
	velocity.y = min(velocity.y, max_fall_speed)

	velocity.x = 0

	if Input.is_action_just_pressed("ui_accept"):
		flap()

	move_and_slide()

func _input(event: InputEvent) -> void:
	if not is_alive:
		return

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			flap()

	if event is InputEventScreenTouch and event.pressed:
		flap()

func flap() -> void:
	if is_alive:
		velocity.y = flap_force

func game_over() -> void:
	if not is_alive:
		return

	is_alive = false

	game_over_screen.show_screen()

	# останавливаем всю игру
	get_tree().paused = true

	print("Игра окончена!")
