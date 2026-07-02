extends CharacterBody2D

class_name Mob

const SPEED = 300.0


func _ready():
	#var mob_types = Array($AnimatedSprite2D.sprite_frames.get.animation_names())
	#$AnimatedSprite2D.animation = mob_types.pick_random()
	$AnimatedSprite2D.play()


func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()


func _physics_process(delta):
	move_and_slide()
