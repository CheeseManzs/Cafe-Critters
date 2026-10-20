extends Card

func _init() -> void:
	cost = 2
	priority = 0
	alignment = ALIGNMENT.Jacks
	description = "Play the top card of your deck as if you played it from your hand. Blackjack: Play me."
	name = "Ace in the Hole"
	tags = ['Utility']
	rarity = RARITY.Epic
	triggersBlackjack = true

func effect(attacker: BattleMonster, defender: BattleMonster):
	pass

func onBlackjack(attacker: BattleMonster):
	pass

func doThing(attacker: BattleMonster, defender: BattleMonster):
	var topDeck = attacker.currentDeck.storedCards[0]
	var topDeckCost = topDeck.cost
	topDeck.cost = 0
	var newSequence = BattleSequence.new([BattleAction.new(attacker, attacker.playerControlled, topDeck.priority, -1, topDeck.selfTarget, topDeck, attacker.battleController)])
	await newSequence.runActions(attacker.battleController)
	topDeck.cost = topDeckCost
