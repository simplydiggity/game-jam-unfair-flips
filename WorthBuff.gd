class_name WorthBuff
extends Buff

func upgrade() -> void:
	super()
	GameManage.worth_mod += 0.5
