extends Area2D
signal hit
@export var speed = 400 #Movement_Speed
var screen_size # Size of the game window.
@export var ProjectileScene: PackedScene
@onready var spawn_point = $ProjectileSpawn
@export var shoot_cooldown = 0.2
var time_since_last_shot = 0.0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		screen_size = get_viewport_rect().size
		hide()	#Hides player at the start


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_since_last_shot += delta
	var velocity = Vector2.ZERO 
	if Input.is_action_pressed("Shoot") and time_since_last_shot >= shoot_cooldown:
		shoot()
		time_since_last_shot = 0.0

	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	
	#Normalize speed so diagonal speed isnt faster	
	if velocity.length() > 0:
			velocity = velocity.normalized() * speed
			
	position += velocity * delta #Updates player position
	position = position.clamp(Vector2.ZERO, screen_size) #Clamp to prevent player leaving screen


func _on_body_entered(body: Node2D) -> void:
		hide() # Player disappears after being hit.
		hit.emit() #emits singaln when hit
		$CollisionPolygon2D.set_deferred("disabled", true) #disables collision after hit
		
		
func shoot():
	var projectile = ProjectileScene.instantiate()
	get_parent().add_child(projectile)
	projectile.position = spawn_point.global_position
	
	var mouse_pos = get_global_mouse_position()
	var direction = (mouse_pos - projectile.position).normalized()	
	projectile.velocity = direction
	
func start(pos): #function to reset player when new game starts
	position = pos
	show()
	$CollisionPolygon2D.disabled = false
