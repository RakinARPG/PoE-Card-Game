extends Node2D

func _ready():
	var deck: DeckConfig = load("res://game/cards/deck_reveal.tres")

	print("Loaded deck:", deck.deck_name)
	print("Cards in deck:", deck.cards.size())

	for card in deck.cards:
		print(card.card_name)
