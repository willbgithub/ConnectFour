extends Control
class_name Cell

var coordinate: Vector2i
var disk: Disk
var game: Game

func _on_selected() -> void:
	print("_on_cell_selected")
	game._on_cell_selected(self)

func _on_unselected() -> void:
	game._on_cell_unselected(self)
