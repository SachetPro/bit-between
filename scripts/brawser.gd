extends Node2D

var simp : bool
var clankerfucker : Vector2 = Vector2.ZERO
var robotlover : Vector2
@onready var newtab1 = $"hundun/tabs/i love gabriel"
@onready var newtab2 = $"hundun/tabs/i love v1"
@onready var newtab3 = $"hundun/tabs/i love v2"
var ind = 0
var tab = 0

func _on_v_1_button_down() -> void:
	simp = true

func _on_v_1_button_up() -> void:
	simp = false

func _process(delta: float) -> void:
	robotlover = clankerfucker - get_global_mouse_position()
	if Input.is_action_pressed("lks") and simp and robotlover != Vector2.ZERO:
		global_position -= robotlover
	clankerfucker = get_global_mouse_position()
	
	if tab == 0:
		$face.visible = true
		$"莨菪".visible = true
		$"曼陀罗(dat)".visible = true
		$"淫羊藿(iowa)".visible = true
		$face2.visible = false
	else:
		$face.visible = false
		$"莨菪".visible = false
		$"曼陀罗(dat)".visible = false
		$"淫羊藿(iowa)".visible = false
		$face2.visible = true

func _on_plus_pressed() -> void:
	tab = 1
	if ind == 0:
		newtab1.visible = true
		ind +=1
	elif ind == 1:
		newtab2.visible = true
		ind += 1
	elif ind == 2:
		newtab3.visible = true
		ind += 1

func _on_market_pressed() -> void:
	tab = 0

func _on_i_love_gabriel_pressed() -> void:
	tab = 1

func _on_i_love_v_1_pressed() -> void:
	tab = 1

func _on_i_love_v_2_pressed() -> void:
	tab = 1
