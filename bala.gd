# bala.gd
extends Area2D

# Puedes ajustar la velocidad de la bala desde el Inspector.
@export var speed = 600.0 

# Esta variable la establecerá el enemigo que dispare la bala.
# Será 1 para moverse a la derecha, o -1 para moverse a la izquierda.
var direction = 1.0


func _ready():
	# Conectamos las señales necesarias usando código.
	# 1. Cuando un cuerpo entre en nuestra área, llama a la función _on_body_entered.
	#body_entered.connect(_on_body_entered)
	# 2. Cuando el timer LifespanTimer termine, llama a la función queue_free (que destruye la bala).
	$LifespanTimer.timeout.connect(queue_free)
	
	# Iniciamos el temporizador. La bala se autodestruirá en 3 segundos si no choca.
	$LifespanTimer.start(3)


func _process(delta):
	# Movemos la bala horizontalmente cada fotograma.
	position.x += direction * speed * delta


# Esta función se ejecuta automáticamente cuando la señal "body_entered" se emite.
func _on_body_entered(body):
	print("bala alcanzo")# La variable "body" es el nodo con el que hemos chocado.
	
	# Si el cuerpo con el que chocamos pertenece al grupo "player"...
	if body.is_in_group("player"):
		print("el objeto es el jugador ")
		# ...y si el jugador tiene una función para recibir daño...
		if body.has_method("die"):
			# ...le hacemos 10 de daño.
			body.die()
	
	# La bala debe destruirse al chocar con casi todo.
	# Hacemos una excepción para que no se destruya si choca con el enemigo que la disparó.
	# (Asegúrate de poner a tus enemigos en un grupo "enemies" para que esto funcione).
	if not body.is_in_group("enemies"):
		queue_free() # Destruye la bala.
