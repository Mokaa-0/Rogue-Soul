extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var enemy_in_range = false
var enemy_attack_cooldown = true
var health = 100
var player_alive = true

const max_speed: int = 100
const acceleration: int = 5
const friction: int = 8

func _physics_process(delta: float) -> void:
	enemy_attack()
	
	if health <= 0:
		player_alive = false
		health = 0
		print("player killed")
	
	var input = Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	).normalized()
	
	if input:
		animated_sprite_2d.play("walk")
		$AnimatedSprite2D.flip_h = true if input.x < 0 else false
		animated_sprite_2d.speed_scale = (velocity/max_speed).distance_to(Vector2.ZERO) + 0.5
	else:
		animated_sprite_2d.play("idle")
		animated_sprite_2d.speed_scale = 0.75
		
	var lerp_weight = delta * (acceleration if input else friction)
	velocity = lerp(velocity, input * max_speed, lerp_weight)
	
	
	move_and_slide()
	
	
func player():
	pass
	
func _on_player_hitbox_body_entered(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_in_range = true

func _on_player_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_in_range = false

func enemy_attack():
	if enemy_in_range and enemy_attack_cooldown == true:
		health = health - 20
		enemy_attack_cooldown = false
		$attack_cooldown.start()
		print(health)


func _on_attack_cooldown_timeout() -> void:
	enemy_attack_cooldown = true
