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
		if event.is_action_pressed("Click"):
			_spit_out_tongue(get_global_mouse_position())
pass

func _spit_out_tongue(target_pos: Vector2):
	if is_on_floor:
			var dir = (target_pos - global_position).normalized()
			apply_central_impulse(dir * 600)
	elif !is_on_floor and !is_swinging:
			hookPoint = get_global_mouse_position()
			is_swinging = true
	elif !is_on_floor and is_swinging:
			tongue.clear_points()
			is_swinging = false
	pass
	
func _get_back_tongue():
	
	pass
 
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if(is_swinging):
		_update_tongue()
		var dir = (hookPoint - global_position).normalized()
		apply_central_force(dir * 1500)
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
