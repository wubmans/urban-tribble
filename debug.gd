extends Node2D

@export var enabled: bool = true
@export var lifetime: float = 0.05

enum Type { LINE, CIRCLE, ARC}

class Item:
	var type: int
	var a: Vector2
	var b: Vector2
	var r: float
	var dir: Vector2
	var half_angle_rad: float
	var color: Color
	var width: float
	var t: float
	var t_max: float
	var segments: int

var items: Array[Item] = []



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "DEBUG"
	print_debug("woopie")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()
	for item in items:
		item.t += delta

	items = items.filter(func(i): return i.t < i.t_max)

func _draw() -> void:
	#draw_line(Vector2.ZERO, Vector2(3.0, 20.0), Color.RED, 2.0)
	for item in items:
		match item.type:
			Type.LINE: draw_line(to_local(item.a), to_local(item.b), item.color, 1.0)
	

func line(a: Vector2, b: Vector2, color: Color = Color.GOLD, duration: float = lifetime):
	var item = Item.new()
	item.type = Type.LINE
	item.a = a
	item.b = b
	item.color = color
	item.t_max = duration
	
	items.append(item)
	
