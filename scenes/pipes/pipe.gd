extends Node2D

signal scored
#this one tells the main scene "santa made it through the gap!"

func _on_score_zone_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		scored.emit()

const PIPE_HALF_HEIGHT = 200.0

func set_gap(gap: float) -> void:
	$TopPipe.position.y = -(PIPE_HALF_HEIGHT + gap / 2.0)
	$BottomPipe.position.y = PIPE_HALF_HEIGHT + gap / 2.0
