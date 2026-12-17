extends Node2D

const SCREEN_HEIGHT = 686.0
const PIPE_GAP = 180.0

const MIN_GAP_CENTER = 220.0
const MAX_GAP_CENTER = 466.0

const PIPE_SCALE_X = 3.0
const PIPE_SPEED = 180.0

@onready var top_pipe: Area2D = $TopPipe
@onready var bottom_pipe: Area2D = $BottomPipe

@onready var top_sprite: Sprite2D = $TopPipe/Sprite2D
@onready var bottom_sprite: Sprite2D = $BottomPipe/Sprite2D

@onready var top_collision: CollisionShape2D = $TopPipe/CollisionShape2D
@onready var bottom_collision: CollisionShape2D = $BottomPipe/CollisionShape2D

var rng = RandomNumberGenerator.new()

@onready var score_zone: Area2D = $ScoreZone

var point_scored = false

func _ready() -> void:
	rng.randomize()
	generate_pipes()


func _process(delta: float) -> void:
	# двигаем пару труб влево
	position.x -= PIPE_SPEED * delta

	# удаляем пару, когда она ушла за экран
	if global_position.x < -100:
		queue_free()

func generate_pipes() -> void:
	var gap_center = rng.randf_range(
		MIN_GAP_CENTER,
		MAX_GAP_CENTER
	)
	
	score_zone.position.y = gap_center

	var gap_top = gap_center - PIPE_GAP / 2.0
	var gap_bottom = gap_center + PIPE_GAP / 2.0

	var top_height = gap_top
	var bottom_height = SCREEN_HEIGHT - gap_bottom

	setup_pipe(top_pipe, top_sprite, top_collision, top_height, true)
	setup_pipe(bottom_pipe, bottom_sprite, bottom_collision, bottom_height, false)

func setup_pipe(pipe: Area2D, sprite: Sprite2D, collision: CollisionShape2D, height: float, is_top: bool) -> void:
	sprite.scale.x = PIPE_SCALE_X
	sprite.scale.y = height / sprite.texture.get_height()

	if is_top:
		pipe.position.y = height / 2.0
	else:
		pipe.position.y = SCREEN_HEIGHT - height / 2.0

	var shape = RectangleShape2D.new()

	shape.size = Vector2(
		sprite.texture.get_width() * PIPE_SCALE_X,
		height
	)
	collision.shape = shape

func _on_pipe_body_entered(body: Node2D) -> void:
	if body.name == "Bird":
		body.game_over()

func _on_score_zone_body_entered(body: Node2D) -> void:
	print("ScoreZone обнаружил: ", body.name)

	if body.name == "Bird" and not point_scored:
		point_scored = true
		print("Начисляем очко!")

		get_tree().current_scene.get_node("Score").add_point()
