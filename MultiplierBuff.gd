class_name MultiplierBuff
extends Buff

func upgrade() -> void:
	super()
	GameManage.multiplier_mod += 0.5
