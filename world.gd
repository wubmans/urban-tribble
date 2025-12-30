extends Node2D

const PLAYER = preload("uid://d3hlytaed1ceo")
const ENEMY = preload("uid://dt2wnbsssstyw")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var player = PLAYER.instantiate()	
	var enemy = ENEMY.instantiate()
	
	var angle : = randf_range(0.0, 2 * PI)
	enemy.global_position = Vector2(cos(angle), sin(angle)) * 400.0
	
	add_child(enemy)
	add_child(player)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if randi() % 1000 > 995: 
		var enemy = ENEMY.instantiate()
	
		var angle : = randf_range(0.0, 2 * PI)
		enemy.global_position = Vector2(cos(angle), sin(angle)) * 400.0
		add_child(enemy)
	
	if Input.is_action_pressed("ui_cancel"):
		get_tree().quit()
	
	pass
