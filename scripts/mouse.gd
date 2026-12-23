extends Sprite2D
@onready var hitbox = $"../line/highbox"
var vulnerable := true
var blood = preload("res://scenes/bloodig.tscn")

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _physics_process(delta: float) -> void:
	global_position = lerp(global_position, get_global_mouse_position(), 17*delta)
	
	var scal = Vector2(0.035, 0.035) if Input.is_action_pressed("lks") else Vector2(0.01, 0.01)
	scale = lerp(scale, scal, 25*delta)

func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("hit") and vulnerable:
		Dialogic.VAR.player_info.hp -= hitbox.dam
		vulnerable = false
		Hitstop.hitstop_short()
		scale = Vector2(0.025, 0.025)
		await get_tree().create_timer(0.1).timeout
		visible = true
		await get_tree().create_timer(0.1).timeout
		visible = false
		await get_tree().create_timer(0.1).timeout
		visible = true
		await get_tree().create_timer(0.1).timeout
		visible = false
		await get_tree().create_timer(0.1).timeout
		visible = true

func _on_timer_timeout() -> void:
	vulnerable = true
