# enemigo_base.gd (VERSIÓN CORRECTA Y LIMPIA)
extends CharacterBody2D

# Puedes añadir aquí variables como @export var health o @export var speed

func _physics_process(delta):
	# Aquí va la lógica de movimiento del enemigo, como move_and_slide()
	pass

# Función para cuando es pisado por el jugador
func _on_stomp_detector_body_entered(body):
	if body.is_in_group("player"):
		die() # Llama a su propia función de morir
		if body.has_method("bounce"):
			body.bounce()

# Función de muerte del propio enemigo
func die():
	print("¡Enemigo derrotado!")
	queue_free()
