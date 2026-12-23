extends Node2D

var docs = preload("res://scenes/docs.tscn")

@onready var UnA = $CanvasLayer/Unofficial/UnA
@onready var OA = $CanvasLayer/Official/OA

func _ready() -> void:
	pass

func _on_st_a_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("lks") and Refs.spawnable:
		var instance = docs.instantiate()
		add_child(instance)
		Refs.spawnable = false
