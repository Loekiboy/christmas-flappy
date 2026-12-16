extends Node2D

signal scored
#this one tells the main scene "santa made it through the gap!"

func _on_score_zone_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		pass
		#scored.emit()


func _on_area_2d_body_entered(body: Node2D) -> void:
	#only a package dropped by santa should score, not santa himself
	if body.is_in_group("package"):
		body.queue_free()
		scored.emit()
