class_name QuestionData 
extends Resource

@export var question: String
@export var responses: Array[ResponseData]

func _init(p_question: String = "", p_responses: Array[ResponseData] = [ResponseData.new()]):
	question = p_question
	responses = p_responses
