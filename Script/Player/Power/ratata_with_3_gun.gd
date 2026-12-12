# Bonus qui donne le tir à 3 canons.
# Scène : scene/Player/Power/ratata_with_3_gun.tscn
extends Area2D

var Speed = 40 

func _physics_process(delta: float) -> void:
	global_position.y += Speed * delta 




func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("Ratata_Spam"):
		body.Ratata_Spam()
		queue_free()
