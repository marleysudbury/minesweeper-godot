extends Control

@export var min_rows: int = 9
@export var max_rows: int = 16
@export var min_cols: int = 9
@export var max_cols: int = 16
@export var min_mines: int = 1
@export var max_mines: int = 100


func _ready():
	$Values/Mines.set_maximum($Values/Columns.value * $Values/Rows.value - 1)
	$Values/Mines.set_value(floor($Values/Mines.minimum + ($Values/Mines.maximum - $Values/Mines.minimum) / 2))


func _on_columns_value_changed(new_value: float) -> void:
	var rows = $Values/Rows.value
	if ($Values/Mines.is_node_ready()):
		$Values/Mines.set_maximum(new_value*rows-1)


func _on_rows_value_changed(new_value: float) -> void:
	var cols = $Values/Columns.value
	
	if ($Values/Mines.is_node_ready()):
		$Values/Mines.set_maximum(new_value*cols-1)
