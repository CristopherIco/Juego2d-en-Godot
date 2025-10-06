# player.gd (VERSIÓN CORRECTA Y LIMPIA)
extends CharacterBody2D

@export var SPEED = 300.0
@export var JUMP_VELOCITY = -600.0
@export var GRAVITY = 1200.0

@onready var jump_sound_player = $JumpSoundPlayer
@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound_player.play()

	var direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	update_animations(direction)
	move_and_slide()
	
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		if not collision.get_collider(): continue
		if collision.get_collider().is_in_group("enemies"):
			die()
			break

func bounce():
	velocity.y = JUMP_VELOCITY

func update_animations(direction):
	if direction > 0: animated_sprite.flip_h = false
	elif direction < 0: animated_sprite.flip_h = true

	if not is_on_floor():
		animated_sprite.play("jump" if velocity.y < 0 else "fall")
	else:
		animated_sprite.play("run" if direction != 0 else "idle")

func die():
	print("¡El jugador ha muerto!")
	# ¡LLAMA AL GameManager, EL ÚNICO QUE SABE RECARGAR NIVELES!
	GameManager.reload_current_level()
