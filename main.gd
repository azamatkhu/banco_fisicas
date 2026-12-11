extends Node2D

@onready var player = $Jugador

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_instance_valid(player):
		if player.global_position.y > 750 or player.global_position.x < -200 or player.global_position.x > 1350:
			get_tree().reload_current_scene()
	
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	
