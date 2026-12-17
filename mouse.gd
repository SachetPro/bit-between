extends Sprite2D
@onready var hitbox = $"../line/highbox"
var vulnerable := true

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _physics_process(delta: float) -> void:
	global_position = lerp(global_position, get_global_mouse_position(), 17*delta)
	
	var scal = Vector2(0.03, 0.03) if Input.is_action_pressed("lks") else Vector2(0.01, 0.01)
	scale = lerp(scale, scal, 25*delta)

func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area == hitbox and vulnerable:
		print("hit")
		Dialogic.VAR.player_info.hp -= hitbox.dam
		vulnerable = false

func _on_timer_timeout() -> void:
	vulnerable = true
