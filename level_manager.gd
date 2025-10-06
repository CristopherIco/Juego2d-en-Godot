class_name LevelManager
extends Node

# --- CAMBIOS IMPORTANTES ---
# Hemos añadido la palabra "static" a las variables y funciones.
# "static" significa que pertenecen a la clase en sí, no a una instancia,
# por lo que podemos acceder a ellas desde cualquier lugar.

static var current_level_index = 0

static var level_paths = [
	"res://scenes/levels/main.tscn",   # Tu primer nivel
	"res://level_2.tscn"  # Tu segundo nivel
	# Añade aquí las rutas a tus futuros niveles
]

# La meta llamará a esta función cuando el jugador la toque.
static func level_completed():
	current_level_index += 1 # Avanzamos al siguiente índice.
	
	# Comprobamos si todavía quedan niveles en la lista.
	if current_level_index < level_paths.size():
		# Si quedan, cargamos la escena del siguiente nivel.
		print("¡Nivel completado! Cargando siguiente nivel...")
		# Necesitamos acceder al árbol de escenas, pero como la función es estática,
		# debemos obtenerlo de esta manera.
		Engine.get_main_loop().get_root().get_tree().change_scene_to_file(level_paths[current_level_index])
	else:
		# Si no quedan, ¡el jugador ha ganado!
		print("¡HAS GANADO EL JUEGO!")
		Engine.get_main_loop().get_root().get_tree().quit()

# El jugador llamará a esta función al morir.
static func reload_current_level():
	print("Recargando nivel actual...")
	# Recargamos la escena del nivel actual.
	Engine.get_main_loop().get_root().get_tree().change_scene_to_file(level_paths[current_level_index])
