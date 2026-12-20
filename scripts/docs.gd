extends Node2D

@onready var Doc = $Doc
@onready var NotDoc = $NotDoc
var selected = false
var rest_point
var rest_nodes = []

func _ready() -> void:
	rest_nodes = get_tree().get_nodes_in_group("zone")
	rest_point = rest_nodes[0].global_position
	randomize()
	var type = randf()
	if type > 0.4:
		Doc.visible = true
	else:
		NotDoc.visible = true
	if Doc.visible == true:
		Refs.of = true
	elif NotDoc.visible == true:
		Refs.un = true

func _on_nda_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("lks"):
		selected = true
	if Input.is_action_just_pressed("gabrielultrakillissohotwtf"):
		Dialogic.start("azar_comms", "unoff")

func _on_doc_a_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("lks"):
		selected = true
	if Input.is_action_just_pressed("gabrielultrakillissohotwtf"):
		Dialogic.start("azar_comms", "off")

func _physics_process(delta: float) -> void:
	if selected:
		global_position = lerp(global_position, get_global_mouse_position(), 15 * delta)
	else:
		global_position = lerp(global_position, rest_point, 10 * delta)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			selected = false
			var shortest_dist = 150
			for child in rest_nodes:
				var distance = global_position.distance_to(child.global_position)
				if distance < shortest_dist:
					rest_point = child.global_position
					shortest_dist = distance

func _on_nda_area_entered(area: Area2D) -> void:
	if !selected:
		if area.is_in_group("un"):
			if Refs.un:
				Refs.un = false
				Dialogic.start("azar_comms", "ap")
				if self.get_child_count() > 0:
					self.get_child(0).queue_free()
					Refs.spawnable = true
		elif area.is_in_group("of"):
			if Refs.un:
				Refs.un = false
				Dialogic.start("azar_comms", "disap")
				if self.get_child_count() > 0:
					self.get_child(0).queue_free()
					Refs.spawnable = true
		else:
			pass

func _on_doc_a_area_entered(area: Area2D) -> void:
	if !selected:
		if area.is_in_group("un"):
			if Refs.of:
				Refs.of = false
				Dialogic.start("azar_comms", "disap")
				if self.get_child_count() > 1:
					self.get_child(1).queue_free()
					Refs.spawnable = true
		elif area.is_in_group("of"):
			if Refs.of:
				Refs.of = false
				Dialogic.start("azar_comms", "ap")
				if self.get_child_count() > 1:
					self.get_child(1).queue_free()
					Refs.spawnable = true
		else:
			pass
