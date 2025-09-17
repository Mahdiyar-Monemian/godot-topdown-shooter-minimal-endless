extends Label

func _process(delta):
	label_settings.font_color.h += 0.5 * delta
