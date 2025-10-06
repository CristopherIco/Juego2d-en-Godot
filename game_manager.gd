# game_manager.gd (Versión final con mensajes)
extends Node

signal coins_updated(new_count)
signal show_message(text) # <-- Nueva señal para los mensajes

var current_level_index = 0
var coins = 0

var level_paths = [
	"res://main.tscn",
    "res://level_2.tscn"
	
]

func add_coin():
	coins += 1
	coins_updated.emit(coins)

func level_completed():
	current_level_index += 1
	if current_level_index < level_paths.size():
		
		# Mostramos un mensaje, esperamos y luego cambiamos de nivel
		show_message.emit("¡Nivel Superado!")
		await get_tree().create_timer(2.0).timeout # Espera 2 segundos
		get_tree().call_deferred("change_scene_to_file", level_paths[current_level_index])
	else:
		# Mostramos el mensaje final de victoria
		show_message.emit("¡HAS GANADO!")
		await get_tree().create_timer(3.0).timeout # Espera 3 segundos
		get_tree().quit()

func reload_current_level():
	# Mostramos el mensaje de Game Over, esperamos y luego recargamos
	show_message.emit("Game Over")
	await get_tree().create_timer(2.0).timeout # Espera 2 segundos
	coins = 0 
	get_tree().call_deferred("change_scene_to_file", level_paths[current_level_index])

func start_game():
	coins = 0
	current_level_index = 0
	get_tree().call_deferred("change_scene_to_file", level_paths[0])
