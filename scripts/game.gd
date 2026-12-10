extends Control

@export var enemies: Array[Enemy]
@export var question_time: float = 3

var round: int
var money: int
var current_enemy: Enemy
var current_rating: int
var past_enemies_index: Array[int]
var questions: Array[QuestionData]

func _ready():
	round = 1
	money = 100
	new_round()

func new_round():
	current_enemy = null
	while current_enemy == null:
		var rand = randi() % len(enemies)
		if not past_enemies_index.has(rand):
			past_enemies_index.append(rand)
			current_enemy = enemies[rand]
	
	questions = []
	var used_index = []
	for i in range(5):
		var index = -1
		while index == -1: 
			var rand = randi() % len(current_enemy.questions)
			if not used_index.has(rand):
				index = rand

		used_index.append(index)
		questions.append(current_enemy.questions[index])
	
	$DialogBox.show_dialog(current_enemy.start_dialog, current_enemy.enemy_name, 1, 1.5)
	await $DialogBox.finish_dialog
	questions_loop()
	
func questions_loop():
	var curr_question_index = 0
	current_rating = 10
	while curr_question_index <= questions.size() - 1:
		$DialogBox.show_question(questions[curr_question_index], current_enemy.enemy_name)
		$ResponsesBox.show_responses(questions[curr_question_index].responses, question_time)
		
		var response: int = await $ResponsesBox.question_finished

		var damage_rate = randi() % 10 + 1
		match response:
			0:
				current_rating -= damage_rate
			1:
				current_rating -= int(damage_rate/2)
			2:
				current_rating += damage_rate - 5
			3:
				current_rating += int(damage_rate/2)
		if current_rating > 11:
			current_rating = 11

		curr_question_index += 1
