# main.gd (Versión Correcta y Limpia)
extends Node2D

@export var player: CharacterBody2D
@export var start_position: Marker2D

func _ready():
	if player and start_position:
		player.global_position = start_position.global_position
