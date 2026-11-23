extends Node

var score = 0

signal on_score_added(int)
signal on_score_updated(int)

func add_score(added_value : int) -> void: 
	score += added_value
	on_score_added.emit(added_value)
	on_score_updated.emit(score)
