class_name BrickColors
extends Resource

@export var color_array : Array[Color]

func get_color(_index : int) -> Color:
	_index = min(_index-1, color_array.size()-1) 
	return color_array[_index]
