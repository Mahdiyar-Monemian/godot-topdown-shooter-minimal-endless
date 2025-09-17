extends CharacterBody2D

var SPEED = 200
var player : Player

func _ready():
	player = get_tree().get_first_node_in_group("Player") as Player
	player.count_enemy(1)

func _physics_process(delta):
	if not player:
		print("SHIT")
		return
	var direction = player.position - position
	direction = direction.normalized()
	look_at(player.position)
	velocity = direction * SPEED
	move_and_slide()

func _on_area_2d_area_entered(area):
	if area.is_in_group("Bullet"):
		player.count_enemy(-1)
		area.queue_free()
		queue_free()
