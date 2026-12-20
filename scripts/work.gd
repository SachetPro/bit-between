extends Panel

var simp : bool
var clankerfucker : Vector2 = Vector2.ZERO
var robotlover : Vector2

func _on_v_1_button_down() -> void:
	simp = true

func _on_v_1_button_up() -> void:
	simp = false

func _process(delta: float) -> void:
	robotlover = clankerfucker - get_global_mouse_position()
	if Input.is_action_pressed("lks") and simp and robotlover != Vector2.ZERO:
		global_position -= robotlover
	clankerfucker = get_global_mouse_position()
