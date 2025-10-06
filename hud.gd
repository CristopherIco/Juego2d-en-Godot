# hud.gd (Versión actualizada)
extends CanvasLayer

@onready var coin_counter_label = $CoinCounterLabel
@onready var message_label = $MessageLabel # <-- Nueva referencia

func _ready():
	# Conexión para el contador de monedas (ya la teníamos)
	GameManager.coins_updated.connect(_on_coins_updated)

	# Conexión nueva para los mensajes de victoria/derrota
	GameManager.show_message.connect(show_message)

	# Actualizamos el texto inicial
	_on_coins_updated(GameManager.coins)

func _on_coins_updated(new_count):
	coin_counter_label.text = "Monedas: " + str(new_count)

# Nueva función para mostrar mensajes
func show_message(text):
	message_label.text = text
	message_label.show() # Hacemos visible el Label
