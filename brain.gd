class_name Brain
extends Node

@export var target = Vector2.INF
@export var body: CharacterBody2D
@export var vision: Vision
@export var is_player : bool = false


var desired_velocity: Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if target == Vector2.INF:
		#if randi() % 5000 > 4950: 
			#set_target()
	if vision:
		var possible_target = vision.get_target()
		if possible_target:
			target = possible_target.global_position
			
	if target != Vector2.INF:
		var distance_to_target = (body.global_position - target).length()
		if distance_to_target < 10.0:
			target = Vector2.INF

	
	
	if is_player:
		_get_player_desired_velocity()
	

func _get_player_desired_velocity():
		
	desired_velocity = Vector2(
		Input.get_action_strength("ui_right")
		- Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down")
		- Input.get_action_strength("ui_up")
	).normalized()
	

#func set_target() -> void:
	#target = Vector2(randf_range(-1000.0, 1000.0), randf_range(-1000.0, 1000.0))	


#func find_targets(nearest: bool = true):
	
	
	
