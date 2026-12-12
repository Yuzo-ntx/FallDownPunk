# Bouton texte qui marche même quand le jeu est en pause.
# Utilisé dans le niveau 2.
extends Button

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
