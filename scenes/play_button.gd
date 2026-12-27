extends Button
@export var mainscene: PackedScene
func _ready() -> void:
	pressed.connect(_play, 4)
func _play():
	get_tree().change_scene_to_packed(mainscene)
