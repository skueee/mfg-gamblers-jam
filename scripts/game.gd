extends Control

@export var enemies: Array[Enemy]

var round: int
var money: int
var current_enemy: Enemy
var questions: Array[QuestionData]

func _ready():
	round = 1
	money = 100

func new_round():
	current_enemy = enemies.pick_random()
	
	questions = []
	var used_index = []
	for i in range(1,5):
		var index = -1
		while index == -1: 
			var rand = randi() % len(current_enemy.questions) - 1
			if not used_index.has(rand):
				index = rand

		used_index.append(index)
		questions.append(current_enemy.questions[index])
	
	$DialogBox.show_dialog(current_enemy.start)
	await $DialogBox.finish_dialog
