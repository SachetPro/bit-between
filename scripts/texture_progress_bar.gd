extends TextureProgressBar

var time = 1.5

func _process(delta: float) -> void:
	value = time
	time -= 0.1
