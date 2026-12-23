extends Node2D

@onready var hp = $CanvasLayer/Bars/HP
@onready var rp = $CanvasLayer/Bars/RP
@onready var pw = $CanvasLayer/Bars/PW
@onready var bars = $CanvasLayer/Bars
@onready var hp_dam = $CanvasLayer/Bars/HP/HP_under
@onready var rp_dam = $CanvasLayer/Bars/RP/RP_under
@onready var pw_dam = $CanvasLayer/Bars/PW/PW_under
@onready var timer = $CanvasLayer/mouse/Timer
@onready var kfight = $CanvasLayer/fightke

var wowfight := false
var vulnerable := true
var fightover := true
var hps = 100
var rps = 50
var pws = 10

func _ready():
	if hps != 100:
		#get_tree().change_scene_to_file("")
		pass
	else:
		Dialogic.start("day1")
		Dialogic.signal_event.connect(_on_dialogic_signal)

func changek1():
	if fightover:
		fightover = false
		Dialogic.start("day1_afterf")
		kfight.play()

func _on_dialogic_signal(argument:String):
	if argument == "fight_s":
		bars.visible = true
		kfight.play("lines")
		wowfight = true
		$CanvasLayer/Spawn/getthere.start()
	elif argument == "fight_e":
		bars.visible = false
		wowfight = false
		kfight.stop()
		$noregrets.playing = false

func _process(_delta: float) -> void:
	Input.warp_mouse(0,2)
	hp.value = Dialogic.VAR.player_info.hp
	rp.value = Dialogic.VAR.player_info.rp
	pw.value = Dialogic.VAR.player_info.pw
	if hps != Dialogic.VAR.player_info.hp and vulnerable:
		timer.start()
		vulnerable = false
		await get_tree().create_timer(0.5).timeout
		hp_dam.value = Dialogic.VAR.player_info.hp
		hps = Dialogic.VAR.player_info.hp
	elif rps != Dialogic.VAR.player_info.rp:
		await get_tree().create_timer(0.5).timeout
		rp_dam.value = Dialogic.VAR.player_info.rp
		rps = Dialogic.VAR.player_info.rp
	elif pws != Dialogic.VAR.player_info.pw:
		await get_tree().create_timer(0.5).timeout
		pw_dam.value = Dialogic.VAR.player_info.pw
		pws = Dialogic.VAR.player_info.pw
	if hp.value <= 40:
		changek1()
	if wowfight:
		Dialogic.Inputs.auto_advance.enabled_forced = true
	else:
		Dialogic.Inputs.auto_advance.enabled_forced = false

func _on_timer_timeout() -> void:
	vulnerable = true
