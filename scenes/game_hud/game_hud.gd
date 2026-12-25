extends Control

@onready var level_label: Label = $ColorRect/MarginContainer/HBoxContainer/LevelLabel
@onready var coin_label: Label = $ColorRect/MarginContainer/HBoxContainer/HBoxContainer/CoinLabel
@onready var score_label: Label = $ColorRect/MarginContainer/HBoxContainer/ScoreLabel

var total_coins: int = 0
var coins_collected: int = 0

func _ready() -> void:
	level_label.text = "LV : %02d" % (GameManager.current_level + 1)
	total_coins = get_tree().get_node_count_in_group(Coin.GROUP_NAME)
	SignalHub.coin_collected.connect(on_coin_collected)
	ScoreManager.score_changed.connect(refresh_labels)
	refresh_labels()
	

func refresh_labels() -> void:
	coin_label.text = "%02d / %02d" % [ coins_collected, total_coins ]
	score_label.text = "%04d" % ScoreManager.current_run_score


func on_coin_collected() -> void:
	coins_collected += 1
	refresh_labels()
	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"):
		GameManager.load_main()
	if event.is_action_pressed("reload"):
		GameManager.reload_current_level()
	if event.is_action_pressed("next"):
		GameManager.load_next_level()	
	
