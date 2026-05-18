extends Resource
class_name DeckConfig

@export var deck_name: String = "Starter Deck"
@export var cards: Array[CardData] = []

# Valida que el mazo tenga al menos 12 cartas.
func is_valid() -> bool:
	return cards.size() >= 12
