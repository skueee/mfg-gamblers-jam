class_name Enemy
extends Resource

@export var enemy_name: String
@export var questions: Array[QuestionData]

@export_subgroup("Dialogs")
@export var start_dialog: Array[String]

@export var end_bad_dialog: Array[String]
@export var end_middle_dialog: Array[String]
@export var end_good_dialog: Array[String]
@export var end_excellent_dialog: Array[String]


func _init(p_enemy_name: String = "john doe", p_questions: Array[QuestionData] = [QuestionData.new()], p_start_dialog: Array[String] = [""], p_end_bad_dialog: Array[String] = [""], p_end_middle_dialog: Array[String] = [""], p_end_good_dialog: Array[String] = [""], p_end_excellent_dialog: Array[String] = [""]):
	enemy_name = p_enemy_name
	questions = p_questions
	start_dialog = p_start_dialog
	end_bad_dialog = p_end_bad_dialog
	end_middle_dialog = p_end_middle_dialog
	end_good_dialog = p_end_good_dialog
	end_excellent_dialog = p_end_excellent_dialog
