
extends CharacterBody2D

@export var speed = 400

var screen_size

signal hit

const JUMP_VELOCITY = -400.0

var direction = "down"

func _on_area_2d_body_entered(body):
	if body.is_in_group("mobs"):
		hide()
		hit.emit()
		$Area2D/CollisionShape2D.set_deferred("disabled", true)


func start(pos):
	position = pos
	show()
	$Area2D/CollisionShape2D.disabled = false


func _ready():
	screen_size = get_viewport_rect().size
	hide()


func _process(delta):
	velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1

	
	if velocity.x < 0:
		direction = "left"
	if velocity.x > 0:
		direction = "right"
	if velocity.y < 0:
		direction = "up"
	elif velocity.y > 0:
		direction = "down"
	
	var _previousDirection = direction
	
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.play("idle_" + direction)
	
	move_and_slide()
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk_right" if velocity.x > 0 else "walk_left"
	if velocity.y != 0:
		$AnimatedSprite2D.animation = "walk_down" if velocity.y > 0 else "walk_up"
