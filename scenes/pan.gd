extends Area2D

signal recogido

@export var velocidad: float = 500.0

func _process(delta: float) -> void:
	position.x -= velocidad * delta
	if position.x < -100: 
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador"):
		recogido.emit()
		queue_free()
