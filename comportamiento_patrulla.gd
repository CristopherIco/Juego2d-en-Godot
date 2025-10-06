# comportamiento_patrulla.gd
extends Node

# Esta variable contendrá el "cuerpo" al que está unido este componente.
@onready var body = get_parent()
@onready var wall_detector = $WallDetector
@onready var floor_detector = $FloorDetector

var direction = 1 # 1 para derecha, -1 para izquierda

func _ready():
	# Asegurarnos de que el cuerpo es un CharacterBody2D
	if not body is CharacterBody2D:
		print("ERROR: El componente de patrulla debe ser hijo de un CharacterBody2D")
		queue_free()

func _physics_process(delta):
	# Aplicar velocidad al cuerpo
	body.velocity.x = direction * body.speed

	# Si el detector de pared choca O el detector de suelo NO choca (borde de un abismo)
	if wall_detector.is_colliding() or not floor_detector.is_colliding():
		direction *= -1 # Invertir la dirección

	# Voltear los detectores para que siempre apunten hacia adelante
	wall_detector.target_position.x = 30 * direction
	floor_detector.target_position.x = 30 * direction

	# Voltear el sprite del cuerpo (opcional, pero útil)
	if body.has_node("AnimatedSprite2D"):
		body.get_node("AnimatedSprite2D").flip_h = (direction == -1)
