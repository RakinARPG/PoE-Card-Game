extends Node

signal deck_empty

var current_deck: DeckConfig
var draw_pile: Array[CardData] = []


func load_deck(deck_config: DeckConfig) -> void:
	current_deck = deck_config

	# Duplicar el array para no modificar el recurso original
	draw_pile = current_deck.cards.duplicate()

	# Barajar las cartas
	draw_pile.shuffle()

	print("Deck loaded with ", draw_pile.size(), " cards.")


func draw_card() -> CardData:
	if draw_pile.is_empty():
		print("Deck is empty.")
		deck_empty.emit()
		return null

	# Tomar la primera carta del mazo
	var card: CardData = draw_pile.pop_front()

	print("Drew card: ", card.card_name)
	print("Cards remaining: ", draw_pile.size())

	if draw_pile.is_empty():
		deck_empty.emit()

	return card


func get_remaining_cards() -> int:
	return draw_pile.size()


func reset_deck() -> void:
	if current_deck:
		load_deck(current_deck)
