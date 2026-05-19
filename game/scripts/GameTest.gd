extends Control

@onready var status_label: Label = $VBoxContainer/Label


func _ready() -> void:
	# ==================================================
	# CONECTAR SEÑALES DEL TURN MANAGER
	# ==================================================
	TurnManager.turn_started.connect(_on_turn_started)
	TurnManager.turn_ended.connect(_on_turn_ended)
	TurnManager.game_over.connect(_on_game_over)

	status_label.text = "Ready for testing."

	# ==================================================
	# PRUEBA DE CARDNODE (UNA CARTA ARRASTRABLE)
	# ==================================================
	var card_scene = preload("res://game/scenes/CardNode.tscn")
	var card: CardNode = card_scene.instantiate()

	# Posicionar la carta lejos de los botones
	card.position = Vector2(500, 100)

	# IMPORTANTE: agregar primero al árbol para que @onready funcione
	add_child(card)

	# Cargar datos y poblar la UI
	var card_data: CardData = load("res://game/cards/ChayulaAcolyte.tres")
	card.setup(card_data)

	# Conectar señal de drag & drop
	card.card_dropped.connect(_on_card_dropped)

	# ==================================================
	# PRUEBA DE DECKMANAGER
	# ==================================================
	print("\n=== DECK MANAGER TEST ===")

	var deck: DeckConfig = load("res://game/cards/deck_reveal.tres")
	DeckManager.load_deck(deck)

	print("Cards in deck after shuffle: ", DeckManager.get_remaining_cards())

	# Robar 3 cartas de prueba solo para verificar la consola
	for i in range(3):
		var drawn_card: CardData = DeckManager.draw_card()
		if drawn_card:
			print("Test draw ", i + 1, ": ", drawn_card.card_name)

	print("Cards remaining after test draws: ", DeckManager.get_remaining_cards())

	# ==================================================
	# PRUEBA DE HAND MANAGER
	# ==================================================
	print("\n=== HAND MANAGER TEST ===")

	# Volver a cargar el mazo para comenzar con todas las cartas
	DeckManager.load_deck(deck)

	# Obtener referencia al nodo PlayerHand
	var hand_manager = $PlayerHand

	# Robar 4 cartas iniciales y mostrarlas visualmente
	hand_manager.draw_initial_hand(4)


# ==================================================
# TURN MANAGER SIGNALS
# ==================================================

func _on_turn_started(turn_num: int) -> void:
	print("Signal: turn_started -> ", turn_num)

	status_label.text = "Turn %d - %s" % [
		turn_num,
		TurnManager.get_state_name()
	]


func _on_turn_ended(turn_num: int) -> void:
	print("Signal: turn_ended -> ", turn_num)


func _on_game_over() -> void:
	print("Signal: game_over")
	status_label.text = "GAME OVER"


# ==================================================
# CARD NODE SIGNAL
# ==================================================

func _on_card_dropped(card_node: CardNode, drop_position: Vector2) -> void:
	print("Card dropped: ", card_node.data.card_name)
	print("Position: ", drop_position)


# ==================================================
# BUTTON CALLBACKS
# ==================================================

func _on_button_start_game_pressed() -> void:
	print("\n=== START GAME ===")
	TurnManager.start_game()


func _on_button_advance_state_pressed() -> void:
	print("\n=== ADVANCE STATE ===")
	TurnManager.advance_turn()

	status_label.text = "Turn %d - %s" % [
		TurnManager.current_turn,
		TurnManager.get_state_name()
	]


func _on_button_test_effects_pressed() -> void:
	print("\n=== TEST EFFECT RESOLVER ===")

	var reveal_card: CardData = load("res://game/cards/ChayulaAcolyte.tres")
	var bleed_card: CardData = load("res://game/cards/WraeclastBleeder.tres")
	var ongoing_card: CardData = load("res://game/cards/VaalSentinel.tres")
	var last_breath_card: CardData = load("res://game/cards/PutridGuardian.tres")

	# Insertar efectos en orden arbitrario
	EffectResolver.push_effect(CardData.Keyword.LAST_BREATH, last_breath_card, null, {})
	EffectResolver.push_effect(CardData.Keyword.BLEED, bleed_card, null, {})
	EffectResolver.push_effect(CardData.Keyword.REVEAL, reveal_card, null, {})
	EffectResolver.push_effect(CardData.Keyword.ONGOING, ongoing_card, null, {})

	# Resolución esperada:
	# REVEAL → ONGOING → BLEED → LAST_BREATH
	EffectResolver.resolve_all()
