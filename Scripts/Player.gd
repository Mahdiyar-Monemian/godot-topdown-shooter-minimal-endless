class_name Player extends CharacterBody2D

const SPEED = 200
const BULLET_SPEED = 500

signal killed_all_enemies
signal entered_portal
var enemy_count := 0
var bullet := preload("res://Scenes/bullet.tscn")

func _physics_process(delta):
	var x_direction = Input.get_axis("left", "right")
	var y_direction = Input.get_axis("up", "down")
	velocity.x = x_direction * SPEED
	velocity.y = y_direction * SPEED
	look_at(get_global_mouse_position())
	
	if Input.is_action_pressed("LMB"):
		if $FireRate.is_stopped():
			shoot()
			$FireRate.start()
	
	move_and_slide()

func shoot():
	var new_bullet = bullet.instantiate() as Area2D
	new_bullet.position = position
	new_bullet.rotation = global_position.angle_to_point(get_global_mouse_position())
	get_tree().root.add_child(new_bullet)

func count_enemy(amount: int):
	enemy_count += amount
	if enemy_count == 0:
		killed_all_enemies.emit()

func _on_area_2d_area_entered(area):
	if area.is_in_group("Enemy"):
		get_tree().reload_current_scene()
	elif area.is_in_group("Portal"):
		area = area as Portal
		if area.active:
			entered_portal.emit()
		
