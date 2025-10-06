# coin.gd
extends Area2D

func _on_body_entered(body):
	# Esta función necesita estar conectada a la señal "body_entered".
	if body.is_in_group("player"):
		# Si el que entra es el jugador, le avisamos al GameManager.
		GameManager.add_coin()

		# Desactivamos la colisión inmediatamente para evitar que se recoja dos veces.
		$CollisionShape2D.set_deferred("disabled", true)

		# Ocultamos el sprite.
		$Sprite.hide()

		# Si tenemos sonido, lo reproducimos y esperamos a que termine.
		if has_node("AudioStreamPlayer"):
			$AudioStreamPlayer.play()
			await $AudioStreamPlayer.finished

		# Finalmente, destruimos la moneda.
		queue_free()
