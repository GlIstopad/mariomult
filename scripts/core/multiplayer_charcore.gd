extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var sprite = $AnimatedSprite2D
@onready var camera = $AnimatedSprite2D/Camera2D
func _ready() -> void:
	$Timer.stop()
	pass
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		sprite.play("jump")
	var direction := Input.get_axis("walk_left", "walk_right")
	if direction:
		velocity.x = direction * SPEED
		sprite.flip_h = direction > 0
		sprite.play("walk")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
func setName(name : String) -> void:
	$NameLabel.text = name
