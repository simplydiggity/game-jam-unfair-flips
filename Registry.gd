class_name Registry
extends Node

var buffs := []

func registerBuff(buff: Buff):
	buff.index = buffs.size()
	buffs.append(buff)
	return buffs.get(buff.index)

func getBuff(i: int):
	return buffs.get(i)
