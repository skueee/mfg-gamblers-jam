extends ColorRect

signal question_finished(choice: int)

var active = false
var total_time: float

func show_responses(responses: Array[ResponseData], time: float):
	show()
	
	%Choice1.text = responses[0].response
	%Choice2.text = responses[1].response
	%Choice3.text = responses[2].response
	
	total_time = time
	$QuestionTime.start(time)
	
	active = true

func _process(_delta: float) -> void:
	if not active:
		return
		
	$ProgressBar.value = ( $QuestionTime.time_left * 100 ) / total_time

func stop(choice: int):
	if not active:
		return

	$QuestionTime.stop()
	hide()
	active = false
	question_finished.emit(choice)

func _on_question_time_timeout() -> void:
	stop(0)

func _on_choice_1_area_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.pressed:
		stop(1)
		print("choose 1")

func _on_choice_2_area_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.pressed:
		stop(2)
		print("choose 2")

func _on_choice_3_area_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.pressed:
		stop(3)
		print("choose 3")

func hover(enter: bool, choice: int):
	var target: RichTextLabel
	match choice:
		1:
			target = %Choice1
		2:
			target = %Choice2
		3:
			target = %Choice3
			
	var text: String
	if enter:
		text = "[b]" + target.text + "[/b]"
	else:
		text = target.text.lstrip("[b]").rstrip("[/b]")
		
	target.text = text

func _on_choice_1_area_mouse_entered() -> void:
	hover(true, 1)

func _on_choice_1_area_mouse_exited() -> void:
	hover(false, 1)


func _on_choice_2_area_mouse_entered() -> void:
	hover(true, 2)

func _on_choice_2_area_mouse_exited() -> void:
	hover(false, 2)


func _on_choice_3_area_mouse_entered() -> void:
	hover(true, 3)

func _on_choice_3_area_mouse_exited() -> void:
	hover(false, 3)
