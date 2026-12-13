extends TextureProgressBar

# properties specifying the beginning and ending values of the h, s, and v properties of
# the tint_progress property of the TextureProgress node (color is specified by HSV)
@export var h_start : float= 0.0
@export var h_end : float = 0.45
@export var s_start : float = 0.3
@export var s_end : float = 0.01
@export var v_start : float = 0.3
@export var v_end : float = 0.01

@onready var label : Label = $Label


func _process(delta: float) -> void:
	update_label()


func update_label():
	label.text = str(floor(value))
