# comportamiento_disparar.gd
extends Node

@export var bullet_scene : PackedScene # Aquí arrastraremos la escena de la bala

@onready var body = get_parent()
@onready var fire_rate_timer = $FireRateTimer

func _ready():
	# Conectamos la señal del timer a nuestra función de disparo
	fire_rate_timer.timeout.connect(shoot)

func shoot():
	if not bullet_scene:
		return
		
	var bullet_instance = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet_instance)
	bullet_instance.global_position = body.global_position
	
	# --- LÍNEAS NUEVAS Y MUY IMPORTANTES ---
	# 1. Determinamos la dirección basándonos en si el sprite del enemigo está volteado.
	var shoot_direction = -1.0 if body.get_node("AnimatedSprite2D").flip_h else 1.0
	
	# 2. Le pasamos esa dirección a la variable "direction" de la bala.
	bullet_instance.direction = shoot_direction
	
	# (Opcional) Si la bala debe salir volteada también.
	if shoot_direction == -1.0:
		bullet_instance.get_node("AnimatedSprite2D").flip_h = true
