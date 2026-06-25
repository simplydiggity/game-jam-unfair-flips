class_name ChanceBuff
extends "res://Buff.gd"

func upgrade() -> void:
	super()
	GameManage.chance += 0.05
