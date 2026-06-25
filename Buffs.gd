class_name Buffs
extends Node

var chance_buff: Buff
var multiplier_buff: Buff
var speed_buff: Buff
var worth_buff: Buff

func registerBuffs(registry: Registry):
	chance_buff = registry.registerBuff(ChanceBuff.new("chance"))
	multiplier_buff = registry.registerBuff(MultiplierBuff.new("multiplier"))
	speed_buff = registry.registerBuff(Buff.new("speed"))
	worth_buff = registry.registerBuff(WorthBuff.new("worth"))
