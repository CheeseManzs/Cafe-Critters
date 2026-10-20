class_name Passive_Hooliquen
extends Status

func _init() -> void:
	effect = EFFECTS.PASSIVE_HOOLIQUEN
	isHidden = true
	carriesOnSwitch = true
	isNumerable = false
	isPositive = true
	X = 0

func onCardBlackjacked(user: BattleMonster, card: Card):
	X += 1
	pass
	
func onCardDiscarded(user: BattleMonster, card: Card):
	X += 1
	pass
	
func onCardPlayed(user: BattleMonster, card: Card):
	if card.power != 0 and X > 0:
		X -= 1

func p_atkBoost(user: BattleMonster = null) -> float:
	return 1 + 0.1 * X

func p_nameMini() -> String:
	return "NUL"

func p_nameFull() -> String:
	return "Hooliquen Passive"
