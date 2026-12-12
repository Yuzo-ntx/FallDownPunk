# Barre de vie du boss (cherche le nœud du groupe « Boss »).
# Scène : scene/Ennemie/Boss/boss_health.tscn
extends Node2D

@onready var Fill1 = $TextureProgressBar2

@onready var Boss = get_tree().get_first_node_in_group("Boss")


func _process(delta: float) -> void:
	if Boss == null :
		return
		
	assign_to_the_boss(Boss.Health)


func assign_to_the_boss(Boss):
	Fill1.value = Boss
