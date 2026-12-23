extends Node2D

const bullet_scene = preload("res://bullethell scripts/bullet.tscn")
@onready var shoot_timer = $Timer
@onready var rotater = $rotatatatata
var getthere = false

var rotate_speed = 70
var shoot_timer_wait_time = 0.1
var spawn_point_count = 10
var radius = 25

func _ready():	
	var step = 2 * PI / spawn_point_count
	
	for i in range(spawn_point_count):
		var spawn_point = Node2D.new()
		var pos = Vector2(radius, 0).rotated(step * i)
		spawn_point.position = pos
		spawn_point.rotation = pos.angle()
		rotater.add_child(spawn_point)
	shoot_timer.wait_time = shoot_timer_wait_time
	shoot_timer.start()

func _process(delta):
	var new_rotation = rotater.rotation_degrees + rotate_speed * delta
	rotater.rotation_degrees = fmod(new_rotation, 360)

func _on_timer_timeout() -> void:
	if getthere:
		for s in rotater.get_children():
			var bullet = bullet_scene.instantiate()
			get_parent().add_child(bullet)
			bullet.position = s.global_position
			bullet.rotation = s.global_rotation	

func _on_getthere_timeout() -> void:
	var layout := Dialogic.Styles.get_layout_node()
	layout.hide()
	getthere = true
	$getout.start()
	$change.start()

func _on_getout_timeout() -> void:
	getthere = false

func _on_change_timeout() -> void:
	radius -= 10
	spawn_point_count += 6
	rotate_speed += 20
