extends StaticBody2D

var bullet := preload("res://Scenes/bullet.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_pressed("LMB"):
		if $FireRate.is_stopped():
			shoot()
			$FireRate.start()

func shoot():
	var new_bullet = bullet.instantiate() as Area2D
	new_bullet.position = position
	new_bullet.rotation = global_position.angle_to_point(get_global_mouse_position())
	get_tree().root.add_child(new_bullet)
