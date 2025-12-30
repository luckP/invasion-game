class_name  MoveComponent extends Node

# -- EXPORTS --
@export var velocity: Vector2

var actor: Node2D

func _ready() -> void:
	actor = get_parent()
	
	if actor == null:
		print("ERROR")
		get_tree().quit()
		
func _process(delta: float) -> void:
	actor.translate(velocity * delta)
