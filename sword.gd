extends Area2D



func _on_sword_body_entered(body: Node2D) -> void:
	print("sword!")
	queue_free()
