# Écran d'accueil (scène de départ du jeu) : lance le niveau 1.
# Scène : scene/Main/Level/uie.tscn
extends CanvasLayer


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("shooting"):
		load_level(1)


func load_level(level):
	get_tree().current_scene.queue_free()
	var Path = "res://scene/Main/Level/level_" + str(level) + ".tscn"
	get_tree().change_scene_to_file(Path)

func _on_play_botton_pressed() -> void:
	
	load_level(1)
