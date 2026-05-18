extends Resource
class_name CardData

@export var card_name: String = "Unnamed Card"
@export var cost: int = 1
@export var power: int = 1
@export var keywords: Array[int] = []
@export_multiline var effect_text: String = ""
@export var art: Texture2D


enum Keyword {
	NONE,
	REVEAL,
	ONGOING,
	LAST_BREATH,
	CORRUPT,
	BLEED
}
	
