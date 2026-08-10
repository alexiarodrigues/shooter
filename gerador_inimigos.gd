extends Node2D
var cena_inimigo
func _ready() -> void:
	cena_inimigo = preload("res://inimigo.tscn")
func _on_timer_timeout() -> void:
	var inimigo = cena_inimigo.instantiate()
	inimigo.position = Vector2(
		1200,
		randf_range(50,600)
	)
	$Timer.wait_time
	add_child(inimigo)
