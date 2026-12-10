extends ColorRect

signal finish_dialog

# Dialog vars
var dialogue_active = false
var curr_dialogue_lines: Array[String]
var curr_dialogue_index: int
var curr_dialogue_delays: Array[float]

func _ready():
	hide()
	
func show_dialog(lines: Array[String], speaker: String, lines_delay: float, end_delay: float):
	show()
	
	curr_dialogue_lines = lines
	curr_dialogue_index = 0
	dialogue_active = true
	curr_dialogue_delays = [lines_delay, end_delay]

	%Speaker.text = speaker
	%DialogueTimer.start(lines_delay)
	show_line(lines[0])


	return finish_dialog

func next_line():
	if curr_dialogue_index >= len(curr_dialogue_lines) - 1:
		hide_dialog()
		return
	
	curr_dialogue_index += 1
	show_line(curr_dialogue_lines[curr_dialogue_index])
	
	if curr_dialogue_index == len(curr_dialogue_lines) - 1:
		%DialogueTimer.start(curr_dialogue_delays[1])
	else:
		%DialogueTimer.start(curr_dialogue_delays[0])

func hide_dialog():
	hide()
	dialogue_active = false
	finish_dialog.emit()

func show_question(question: QuestionData, speaker: String):
	show()
	%Speaker.text = speaker
	show_line(question.question)

func show_line(line: String):
		%Text.text = line

func _on_dialogue_timer_timeout() -> void:
	next_line()
