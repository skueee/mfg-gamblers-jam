class_name Enemy
extends Resource

@export var enemy_name: String
@export var questions: Array[QuestionData]

@export_subgroup("Dialogs")
@export var start: String

@export var end_bad: String
@export var end_middle: String
@export var end_good: String
@export var end_excellent: String


func _init(p_enemy_name = "john doe", p_questions = [], p_start = "", p_end_bad = "", p_end_middle = "", p_end_good = "", p_end_excellent = ""):
	enemy_name = p_enemy_name
	questions = p_questions
	start = p_start
	end_bad = p_end_bad
	end_middle = p_end_middle
	end_good = p_end_good
	end_excellent = p_end_excellent
