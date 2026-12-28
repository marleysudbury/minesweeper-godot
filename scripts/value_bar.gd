extends Control

signal value_changed(new_value: float)

@export var minimum: float = 1
@export var maximum: float = 10
var value: float
@onready var slider
var spinner

@export var label : String:
	set(value):
		$MarginContainer/Stack/Label.text = value
	get():
		return $MarginContainer/Stack/Label.text

func set_minimum(new_value: float) -> void:
	minimum = new_value
	slider.min_value = new_value
	spinner.min_value = new_value
	
func set_maximum(new_value: float) -> void:
	maximum = new_value
	slider.max_value = new_value
	spinner.max_value = new_value
	
func set_value(new_value: float) -> void:
	if (new_value >= minimum and new_value <= maximum):
		value = new_value
		slider.value = new_value
		spinner.value = new_value
		value_changed.emit(new_value)

func _ready():
	slider = $MarginContainer/Stack/HBoxContainer/HSlider
	spinner = $MarginContainer/Stack/HBoxContainer/SpinBox
	
	set_minimum(minimum)
	set_maximum(maximum)
	set_value(floor(minimum + (maximum - minimum) / 2))
	
func _on_h_slider_value_changed(new_value: float) -> void:
	if spinner.value != new_value:
		set_value(new_value)


func _on_spin_box_value_changed(new_value: float) -> void:
	if slider.value != new_value:
		set_value(new_value)
