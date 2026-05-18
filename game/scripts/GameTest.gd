extends Control

@onready var status_label: Label = $VBoxContainer/Label


func _ready() -> void:
	# Conectar señales del TurnManager
	TurnManager.turn_started.connect(_on_turn_started)
	TurnManager.turn_ended.connect(_on_turn_ended)
	TurnManager.game_over.connect(_on_game_over)

	status_label.text = "Ready for testing."

	# Crear e instanciar una carta de prueba
	var card_scene = preload("res://game/scenes/CardNode.tscn")
	var card: CardNode = card_scene.instantiate()

	# Posicionar la carta antes de agregarla al árbol
	card.position = Vector2(500, 100)

	# IMPORTANTE: primero agregar al árbol para que @onready se inicialice
	add_child(card)

	# Cargar los datos de la carta y poblar la UI
	var card_data: CardData = load("res://game/cards/ChayulaAcolyte.tres")
	card.setup(card_data)

	# Conectar la señal de soltar la carta
	card.card_dropped.connect(_on_card_dropped)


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


func _on_card_dropped(card_node: CardNode, drop_position: Vector2) -> void:
	print("Card dropped: ", card_node.data.card_name)
	print("Position: ", drop_position)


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

	# Debe resolverse en orden:
	# REVEAL → ONGOING → BLEED → LAST_BREATH
	EffectResolver.resolve_all()
	
