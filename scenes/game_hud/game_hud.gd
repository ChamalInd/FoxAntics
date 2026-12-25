extends Control

@onready var level_label: Label = $ColorRect/MarginContainer/HBoxContainer/LevelLabel
@onready var coin_label: Label = $ColorRect/MarginContainer/HBoxContainer/HBoxContainer/CoinLabel
@onready var score_label: Label = $ColorRect/MarginContainer/HBoxContainer/ScoreLabel
@onready var game_over_rect: ColorRect = $GameOverRect
@onready var win_sound: AudioStreamPlayer2D = $WinSound
@onready var lose_sound: AudioStreamPlayer2D = $LoseSound
@onready var complete_label: Label = $GameOverRect/VBoxContainer/CompleteLabel
@onready var results_label: Label = $GameOverRect/VBoxContainer/ResultsLabel
@onready var timer: Timer = $Timer
@onready var heart_container: HBoxContainer = $ColorRect/MarginContainer/HBoxContainer2

var total_coins: int = 0
var total_enemies: int = 0
var coins_collected: int = 0
var enemies_killed: int = 0
var did_completed: bool = false
var can_continue: bool = false 
var hearts: Array[TextureRect] = []


func _ready() -> void:
	get_tree().paused = false
	
	for heart in heart_container.get_children():
		if heart is TextureRect: hearts.append(heart)
	
	level_label.text = "LV : %02d" % (GameManager.current_level + 1)
	total_coins = get_tree().get_node_count_in_group(Coin.GROUP_NAME)
	total_enemies = get_tree().get_node_count_in_group(EnemyBase.GROUP_NAME)
	
	SignalHub.coin_collected.connect(on_coin_collected)
	SignalHub.level_completed.connect(on_level_completed)
	SignalHub.enemy_killed.connect(on_enemy_killed)
	SignalHub.died.connect(on_lose_level)
	ScoreManager.score_changed.connect(refresh_labels)
	
	refresh_labels()
	

func refresh_labels() -> void:
	coin_label.text = "%02d / %02d" % [ coins_collected, total_coins ]
	score_label.text = "%04d" % ScoreManager.current_run_score


func on_coin_collected() -> void:
	coins_collected += 1
	refresh_labels()
	

func on_lose_level(lives_remain: int) -> void:
	for i in range(hearts.size()):
		hearts[i].visible = lives_remain > i
	
	if lives_remain <= 0:
		did_completed = false
		level_ended()


func on_enemy_killed() -> void:
	enemies_killed += 1
	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"):
		GameManager.load_main()
	if event.is_action_pressed("reload"):
		GameManager.reload_current_level()
	if event.is_action_pressed("next"):
		GameManager.load_next_level()	
	if event.is_action_pressed("jump") and can_continue:
		if did_completed:
			GameManager.load_next_level()
		else:
			GameManager.load_main()
	

func on_level_completed() -> void:
	did_completed = true
	level_ended()


func level_ended() -> void:
	get_tree().paused = true
	timer.start()
	
	game_over_rect.show()
	
	if did_completed:
		win_sound.play()
		complete_label.text = "Level Completed!"
	else:
		lose_sound.play()
		complete_label.text = "Game Over!"
	
	results_label.text = "%02d / %02d Coins\n%02d / %02d Enemies killed" % [ 
		coins_collected, total_coins, enemies_killed, total_enemies
	]


func _on_timer_timeout() -> void:
	can_continue = true
