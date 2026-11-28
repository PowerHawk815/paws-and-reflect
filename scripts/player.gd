class_name Player
extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = -400.0

enum State {MOVE, DEAD}
@onready var current_state: State = State.MOVE

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var camera_look_direction: Vector2 = Vector2.RIGHT

func _physics_process(delta: float) -> void:
	match current_state:
		State.MOVE:
			state_move(delta)
		State.DEAD:
			pass
	
	move_and_slide()

func state_move(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		velocity.x = direction * SPEED
		camera_look_direction.x = direction
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true
	
	if direction != 0:
		animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("idle")
