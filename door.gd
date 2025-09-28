extends Node2D

var is_open = false

func open_door():
	if not is_open:
		$AnimationPlayer.play("open")
		is_open = true
