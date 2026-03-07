extends Node
@export var enemy_scene: PackedScene
var score
var is_game_over = false


# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func game_over() -> void:
	is_game_over = true
	$ScoreTimer.stop()
	$EnemyTimer.stop()
	$HUD.show_game_over()

func new_game():
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	get_tree().call_group("mobs", "queue_free")
	
func _on_enemy_timer_timeout() -> void:
	#new enemy instance
	var enemy = enemy_scene.instantiate()
	
	#Choose starting location for enemy
	var enemy_spawn_location = $EnemyPath/EnemySpawnLocation
	enemy_spawn_location.progress_ratio = randf()
	
	#set enemy directon
	var direction = enemy_spawn_location.rotation + PI / 2 
	direction += randf_range(-PI / 4, PI / 4)
	enemy.rotation = direction
	
	#set speed for enemy
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	enemy.linear_velocity = velocity.rotated(direction)
	enemy.position = enemy_spawn_location.position

	#spawn enemy
	add_child(enemy)

	
func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)


func _on_start_timer_timeout() -> void:
	$EnemyTimer.start()
	$ScoreTimer.start()
