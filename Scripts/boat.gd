extends CharacterBody2D

@export var speed: float = 250.0
@export var turn_speed: float = 3.0

func _physics_process(delta: float) -> void:
	var turn_direction := Input.get_axis("ui_left", "ui_right")
	rotation += turn_direction * turn_speed * delta
	
	var thrust := Input.get_axis("ui_down", "ui_up")
	var foward_direction := Vector2.RIGHT.rotated(rotation)
	
	var target_velocity := foward_direction * thrust * speed
	velocity = velocity.lerp(target_velocity, 3.0 * delta)
	
	move_and_slide()
