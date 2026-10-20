class_name Monster
extends Resource

#list of roles
enum ROLE {
	Point,
	Payoff,
	Support
}

# fixed features of the monster.
@export var id: int
@export var name: String
@export var tags: Array[String]
@export var alignment: Card.ALIGNMENT
@export var role: String
@export var dexEntry: String
@export var sprite: Texture
@export var spriteScale: float = 1
@export var heldItem: HeldItem
@export var passive: Script
@export var deck: Zone

# variables related to what cards they have and gain access to.
@export var startingCardPool: Zone
@export var levelupCards: Array[Zone]

# strings that store info about their stat growth curves.
@export var rawHealth: int #Base Health Stat
@export var rawAttack: int #Base Attack Stat
@export var rawDefense: int #Base Defense Stat
@export var rawSpeed: int #Base Speed Stat

@export var levelingType: String
@export var levelingItems: Array[String]

# Depreciated
@export var statHealth: Array
@export var statAttack: Array
@export var statDefense: Array
@export var statSpeed: Array

# level
@export var level: int
static var MAX_LEVEL: int = 50
static var AVG_BASE_STAT: float = 10
static var AVG_MIN_STAT: float = 10
static var AVG_MAX_STAT: float = 100 #50
static var EXPONENTIAL_SCALING: float = 0.963 #0.463

@export var battleOffset: Vector2

static var curveCache = {}

static func statFormula(lv, base):
	return pow((float)(lv - 1)/(float)(MAX_LEVEL - 1), EXPONENTIAL_SCALING) * (base/AVG_BASE_STAT) * (AVG_MAX_STAT - AVG_MIN_STAT) + AVG_MIN_STAT

static func generateStatCurve(baseStat) -> Curve:
	if curveCache.has(baseStat):
		return curveCache.get(baseStat)
	var statCurve = Curve.new()
	for i in range(MAX_LEVEL):
		var stat = statFormula(i,baseStat)
		statCurve.add_point(Vector2(i/float(MAX_LEVEL),stat))
	curveCache[baseStat] = statCurve
	return statCurve

func _init(p_id = 0, p_name = "null", p_sprite = null, p_deck = null, p_startingCardPool = null, 
			p_statHealth = [1], p_statDefense = [1], p_statAttack = [1], p_statSpeed = [1],
			p_level = 0, rawH = 8, rawA = 10, rawD = 10, rawS = 10):
	print("initializing: ",p_name)
	id = p_id
	name = p_name
	sprite = p_sprite
	deck = p_deck
	startingCardPool = p_startingCardPool
	statHealth = p_statHealth
	statDefense = p_statDefense
	statAttack = p_statAttack
	statSpeed = p_statSpeed
	
	level = p_level
	rawHealth = rawH
	rawAttack = rawA
	rawDefense = rawD
	rawSpeed = rawS
	#if deck.storedCards.size() == 0:
	#	deck.storedCards = startingCardPool.storedCards;

static func getStat(inputLevel, growth):
	print("using raw: ", growth)
	print("with lv ", inputLevel, ": sampling at ",inputLevel*1.0/MAX_LEVEL)
	var s = ceil(statFormula(inputLevel, growth))
	print("lv. ",inputLevel," with base ",growth,": ", s)
	return s

func getHeldItem() -> HeldItem:
	if heldItem == null:
		heldItem = HeldItem.new()
	return heldItem

func getHealth(inputLevel = level):
	var scalingLine = clampf(float(inputLevel)/float(MAX_LEVEL*0.5), 0, 1)
	var hpScaling = Util.linearMap(scalingLine, 1.5, 4)
	return ceil(hpScaling)*getStat(inputLevel, rawHealth)
	
func getDefense(inputLevel = level): 
	return getStat(inputLevel, rawDefense)
	
func getAttack(inputLevel = level): 
	return getStat(inputLevel, rawAttack)

func getSpeed(inputLevel = level):
	return getStat(inputLevel, rawSpeed)

func getStatArray(inputLevel = level) -> Array:
	return [getHealth(inputLevel), getAttack(inputLevel), getDefense(inputLevel), getSpeed(inputLevel)]
	
