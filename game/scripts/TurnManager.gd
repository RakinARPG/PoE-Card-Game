extends Node

signal turn_started(turn_num: int)
signal turn_ended(turn_num: int)
signal game_over()

enum GameState {
	SETUP,
	DRAW,        # ← Ahora es la primera fase del turno
	PLANNING,
	REVEALING,
	RESOLVING,
	GAME_OVER
}

var current_turn: int = 0
var max_turns: int = 6
var mana: Array[int] = [1, 2, 3, 4, 5, 6]

var current_state: GameState = GameState.SETUP


func start_game() -> void:
	current_turn = 1
	current_state = GameState.DRAW   # ← El juego comienza en DRAW

	print("Game started")
	print("Turn %d started" % current_turn)
	print("State: DRAW")

	turn_started.emit(current_turn)


func advance_turn() -> void:
	match current_state:
		GameState.DRAW:
			current_state = GameState.PLANNING
			print("State: PLANNING")

		GameState.PLANNING:
			current_state = GameState.REVEALING
			print("State: REVEALING")

		GameState.REVEALING:
			current_state = GameState.RESOLVING
			print("State: RESOLVING")

		GameState.RESOLVING:
			turn_ended.emit(current_turn)

			if current_turn >= max_turns:
				current_state = GameState.GAME_OVER
				print("Game Over")
				game_over.emit()
				return

			current_turn += 1
			current_state = GameState.DRAW   # ← El siguiente turno empieza en DRAW

			print("Turn %d started" % current_turn)
			print("State: DRAW")
			turn_started.emit(current_turn)

		GameState.GAME_OVER:
			print("The game has already ended.")


func get_current_mana(player_id: int) -> int:
	# player_id se deja para futuras expansiones (modificadores por jugador).
	return mana[min(current_turn - 1, mana.size() - 1)]


func get_state_name() -> String:
	return GameState.keys()[current_state]
