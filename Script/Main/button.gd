# Bouton image qui marche même quand le jeu est en pause.
# Utilisé dans les niveaux 1, 3 et 4.
extends TextureButton

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
