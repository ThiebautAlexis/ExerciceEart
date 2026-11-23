class_name ScoreControl
extends Control

@export var score_label : Label
@export var score_added_label : Label

func _enter_tree() -> void:
	ScoreManager.on_score_added.connect(add_score)
	ScoreManager.on_score_updated.connect(display_score)

func _exit_tree() -> void:
	ScoreManager.on_score_added.disconnect(add_score)
	ScoreManager.on_score_updated.disconnect(display_score)

func add_score(score_added :int) -> void:
	score_added_label.offset_transform_position_ratio.y = 0
	score_added_label.text = "+" + str(score_added)
	score_added_label.modulate.a = 1
	var tween = get_tree().create_tween()
	tween.tween_property(score_added_label, "modulate:a", 0, .5)
	tween.set_parallel(true)
	tween.tween_property(score_added_label, "offset_transform_position_ratio:y", -1, .5)
	
func display_score(score : int) -> void:
	score_label.text = str(score)
