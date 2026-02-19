extends Area2D
@export var projectile_speed = 400
var velocity = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play()  # Start playing the animation

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position += velocity * projectile_speed * delta
	rotation = velocity.angle()
	if position.x < 0 or position.x > 480 or position.y < 0 or position.y > 720:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		queue_free()
		body.queue_free()
