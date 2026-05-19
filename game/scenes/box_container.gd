extends HBoxContainer  # CAMBIADO: De 'Node' a 'HBoxContainer' porque tu nodo es un contenedor
class_name HandManager

signal card_play_requested(card_node)

@export var player_id: int = 0
@export var hide_cards: bool = false
@export var max_hand_size: int = 7

var hand_cards: Array[CardNode] = []

# SOLUCIÓN: Al usar 'self', 'hand_container' hará referencia a este mismo nodo
@onready var hand_container: HBoxContainer = self

const CARD_SCENE = preload("res://game/scenes/CardNode.tscn")


func add_card(card_data: CardData) -> CardNode:
	if hand_cards.size() >= max_hand_size:
		print("Hand is full.")
		return null

	var card: CardNode = CARD_SCENE.instantiate()

	hand_container.add_child(card)
	card.setup(card_data)

	if hide_cards:
		card.modulate.a = 0.4
		card.get_node("NameLabel").text = "Hidden"
		card.get_node("CostLabel").text = "?"
		card.get_node("PowerLabel").text = "?"
		card.get_node("TextLabel").text = ""

	# CORRECCIÓN: Quitamos el '.bind(card)' porque causaba un conflicto con los argumentos de la señal nativa
	card.card_dropped.connect(_on_card_dropped)

	hand_cards.append(card)

	print("Added to hand:", card_data.card_name)

	return card


func remove_card(card_node: CardNode) -> void:
	if hand_cards.has(card_node):
		hand_cards.erase(card_node)
		card_node.queue_free()
		print("Removed from hand:", card_node.data.card_name)


func can_play_card(card_data: CardData) -> bool:
	return card_data.cost <= TurnManager.get_current_mana(player_id)


func draw_card_to_hand() -> void:
	var card_data = DeckManager.draw_card()
	if card_data:
		add_card(card_data)


func draw_initial_hand(count: int = 4) -> void:
	for i in range(count):
		draw_card_to_hand()


func _on_card_dropped(_drop_position: Vector2, card_node: CardNode) -> void:
	if can_play_card(card_node.data):
		print("Card can be played:", card_node.data.card_name)
		card_play_requested.emit(card_node)
	else:
		print("Not enough mana to play:", card_node.data.card_name)
		card_node.position = card_node.original_position
