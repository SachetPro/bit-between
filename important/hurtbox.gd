class_name hurtbox
extends Area2D

var hp = Dialogic.VAR.player_info.hp

func _on_area_entered(hitbox) -> void:
	var dam = hitbox.damage
	hp -= dam
