extends RigidBody2D


@onready var tongue: Line2D = $Line2D
@onready var gyat: Area2D = $Area2D



var is_on_floor = true
var is_swinging = false
var hookPoint = Vector2.ZERO


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input(event):
		if event is InputEventMouseButton and event.is_pressed() and is_on_floor:
			var dir = (get_global_mouse_position() - global_position).normalized()
			apply_central_impulse(dir * 600)
		elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed() and !is_on_floor:
			hookPoint = get_global_mouse_position()
			is_swinging = true
		
			
			
pass
 
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if(is_swinging):
		_update_tongue()
		var dir = (hookPoint - global_position).normalized()
		apply_central_force(dir * 1200)
	elif(!is_swinging):
		tongue.clear_points()
	
	pass
	
	
func _update_tongue():
	tongue.clear_points()
	tongue.add_point(Vector2.ZERO)
	tongue.add_point(to_local(hookPoint))
	
	pass

func _on_area_2d_body_entered(body: Node2D) -> void:
	is_swinging = false
	is_on_floor = true
	print("Floor = true")
	pass # Replace with function body.


func _on_area_2d_body_exited(body: Node2D) -> void:
	is_on_floor = false
	print("Floor = false")

	pass # Replace with function body.
