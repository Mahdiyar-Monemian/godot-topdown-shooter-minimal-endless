extends Area2D

var speed = 1000

func _process(delta):
	position += transform.x * speed * delta



func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()


func _on_body_entered(body: Node2D):
	if "Level" in body.name:
		queue_free()
