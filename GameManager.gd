class_name GameManager
extends Control

var pixel_font = preload("res://font/ari-w9500.ttf")

var registry := Registry.new()
var random = RandomNumberGenerator.new()
var cash :float = 0
var chance: float = 0.1
var multiplier: int = 0
var multiplier_mod: float = 1
var worth_mod: float = 1
var flips: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	random.randomize()
	BuffG.registerBuffs(self.registry)

	
func getRegistry():
	return self.registry

func determineFlip():
	var f = random.randf()
	if(f < chance):
		determineMultiplier(true)
		cash += determineCash()
		flips += 1
		return true
	else:
		determineMultiplier(false)
		return false
func determineCash():
	if(multiplier > 1):
		return (10 * worth_mod) * (multiplier * multiplier_mod)
	else:
		return 10 * worth_mod
func determineMultiplier(heads: bool):
	if(heads):
		multiplier += 1
	else:
		multiplier = 0
func get_font() -> Font:
	return pixel_font
