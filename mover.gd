class_name Move extends Node

@export var body: CharacterBody2D
@export var brain: Brain
@export var speed: float = 30.0

@export var debug: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(body, "No body set on this mover")
	assert(brain, "No brain set on this mover")
	pass # Replace with function body.

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if !brain:
		return
	
	if brain.target != Vector2.INF:
		brain.desired_velocity = (brain.target - body.global_position).normalized()
		Debug.line(brain.target, body.global_position)
	else:
		brain.desired_velocity = Vector2.ZERO
	
	
	
	pass

func _physics_process(delta: float) -> void:
	if brain: 
		body.velocity = brain.desired_velocity * speed * delta * 1000.0
	body.move_and_slide()
