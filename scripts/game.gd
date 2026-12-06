extends Control

@export var enemies: Array[Enemy]

var round: int
var money: int
var current_enemy: Enemy
var past_enemies_index: Array[int]
var questions: Array[QuestionData]

func _ready():
	round = 1
	money = 100
	new_round()

func new_round():
	current_enemy = null
	while current_enemy == null:
		print("hey")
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
	print("shown")
	await $DialogBox.finish_dialog
