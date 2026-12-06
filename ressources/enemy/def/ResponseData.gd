class_name ResponseData
extends Resource

@export var response: String
@export var type: ResponseType

enum ResponseType {GOOD, MIDDLE, BAD}

func _init(p_type = ResponseType.GOOD, p_response = ""):
	type = p_type
	response = p_response
