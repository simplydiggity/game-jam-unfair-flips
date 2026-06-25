class_name Buff
extends Node

var buff_name: String
var index: int
var level: int = 1
var cost: float = 10
var maxLevel: int = 10

func _init(b: String):
	buff_name = b

func upgrade() -> void:
	if(GameManage.cash >= getCost() && self.level < maxLevel):
		GameManage.cash -= getCost()
		self.level += 1
func getCost() -> float:
	return cost * level
