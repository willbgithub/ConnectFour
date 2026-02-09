extends Control
class_name Game

@export var cellPrefab: PackedScene = preload("res://Scenes/Cell.tscn")
@export var diskPrefab: PackedScene = preload("res://Scenes/Disk.tscn")
@export var cellBoard: GridContainer
@export var diskBoard: Control
var player1: Player = preload("res://Scripts/Player1.tres")
var player2: Player = preload("res://Scripts/Player2.tres")
var activePlayer: Player
var columns: int = 7
var rows: int = 6

var cells: Array[Cell] = []

func _ready() -> void:
	GenerateBoard()
	activePlayer = player1

func GenerateBoard() -> void:
	diskBoard.size = cellBoard.size
	diskBoard.position = cellBoard.position
	for child: Node in cellBoard.get_children():
		child.queue_free()
	for row: int in rows:
		for column: int in columns:
			var cell: Cell = cellPrefab.instantiate()
			cell.coordinate = Vector2i(column, row)
			cell.game = self
			cellBoard.add_child(cell)

func _on_cell_selected(cell: Cell):
	var ghostDisk: Disk = diskPrefab.instantiate()
	ghostDisk.ghost = true;
	ghostDisk.SetColor(activePlayer.playerColor)
	ghostDisk.position = cell.position
	ghostDisk.coordinate = cell.coordinate
	diskBoard.add_child(ghostDisk)
	
func _on_cell_unselected(cell: Cell):
	pass
