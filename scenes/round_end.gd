extends Control

func init(score: int, initial_value: int, final_value: int):
	%InitialValue.hide()
	%NewValue.hide()
	
	$AnimationPlayer.play("open_1")
	await $AnimationPlayer.animation_finished
	
	await score_animation(score)
	await value_animation(initial_value, final_value)

func score_animation(score: int):
	if score == 11:
		return
		
	var tween = create_tween()
	tween.tween_property($VBoxContainer/ProgressBar, "value", score, 1.0 + 0.1*score).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	await tween.finished
	tween.kill()

func value_animation(initial_value: int, final_value: int):
	%InitialValue.text = "Initial value: [color=spring_green]$" + str(initial_value)
	%NewValue.text = "Initial value: [color=spring_green]$" + str(initial_value)
	
	%InitialValue.show()
	%NewValue.show()
	
	$AnimationPlayer.play("open_2")
	await $AnimationPlayer.animation_finished
	
	var value_color: String = "tomato" if (final_value-initial_value) < 0 else "spring_green"
	var tween = create_tween()
	tween.tween_method(get_number_value_for_value_animation.bind(value_color), initial_value, final_value, 0.5 + 0.05*(abs(final_value-initial_value)))

func get_number_value_for_value_animation(value: int, color: String):
	%NewValue.text = "New value: [color=%s]$%d[/color]" % [color, value]

func _ready():
	init((randi() % 11), 100, 50)
