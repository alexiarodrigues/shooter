extends Node2D

@export var vidas_node: Label
@export var pontos_node: Label
@export var player:CharacterBody2D

var pontos = 0

func atualizar_hud():
	if player.vidas > 0:
		vidas_node.text = " Vidas: " + str(player.vidas)
		pontos_node.text = "Pontos: " + str(pontos)
	else:
		$Fim.visible = true
		get_tree().paused = true
func _process(_delta):
	if player.vidas<= 0:
		if Input.is_action_just_pressed("ui_accept"):
			get_tree().paused = false
			get_tree().change_scene_to_file("res://menu.tscn")
	
	
	
