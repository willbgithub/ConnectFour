extends Control
class_name Disk

var coordinate: Vector2i
var player: Player
var ghost: bool
var color: Color

@export var fill: TextureRect
@export var outline: TextureRect

func SetColor(color: Color):
	fill.modulate = color
	self.color = color
