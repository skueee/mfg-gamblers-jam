extends Control

@export var enemies: Array[Enemy]

var round: int
var money: int
var current_enemy: Enemy

func _ready():
	round = 1
	money = 100

func new_round():
	current_enemy = enemies.pick_random()
