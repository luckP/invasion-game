class_name MoveInputComponent extends Node

# -- EXPORTS -- 
@export var speed: int = 100

var move_component: MoveComponent

func _ready() -> void:
	move_component = get_parent()

func _input(_event: InputEvent) -> void:
	var input_axis = Input.get_axis("ui_left", "ui_right")
	move_component.velocity = Vector2(
		input_axis * speed, 0
	)

	
