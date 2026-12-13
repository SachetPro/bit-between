extends Panel

var simp : bool
var jojopose : Vector2 = Vector2.ZERO
var imtan : Vector2

func _i_want_gabriel_ultrakill_so_bad() -> void:
	simp = true

func _I_WANT_HIM_SO_BADDDDD() -> void:
	simp = false

func _process(delta: float) -> void:
	imtan = jojopose - get_global_mouse_position()
	if Input.is_action_pressed("lks") and simp and imtan != Vector2.ZERO:
		global_position -= imtan
	jojopose = get_global_mouse_position()
