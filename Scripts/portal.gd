class_name Portal extends Area2D

var active: bool

# Called when the node enters the scene tree for the first time.
func _ready():
	set_active(false)
	
func _process(delta):
	$Sprite2D.modulate.h += .5 * delta

func set_active(b: bool):
	active = b
	if active:
		show()
	else:
		hide()
