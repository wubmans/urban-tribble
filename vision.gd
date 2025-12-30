extends Node

class_name Vision

@export var max_results: int = 30
@export var body : CharacterBody2D
@export var radius: float = 100.0
@export var collision_mask: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(body, "Body required for vision")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func get_target():
	var targets = _find_targets_in_range(radius, collision_mask)
	if targets: 
		for target in targets:
			if target.collision_mask == 4:
				continue
			
	pass
	
func _find_targets_in_range(radius: float, collision_mask: int): 

	#var space := origin.get_world_2d().direct_space_state
	var space: PhysicsDirectSpaceState2D = get_viewport().get_world_2d().direct_space_state

	var circle := CircleShape2D.new()
	circle.radius = radius

	var q := PhysicsShapeQueryParameters2D.new()
	q.shape = circle
	q.transform = Transform2D(0.0, body.global_position)
	#q.collision_mask = collision_mask
	#q.exclude = [origin]

	var results: Array[Node2D] = []
	
	for hit in space.intersect_shape(q, max_results):
		var col = hit.get("collider")
		if col is Node2D:
			results.append(col)

	return results
