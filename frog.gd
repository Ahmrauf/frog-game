extends RigidBody2D


@onready var tongue: Line2D = $Line2D
@onready var gyat: Area2D = $Area2D

@onready var ray: RayCast2D = $RayCast2D



var is_on_floor = true
var is_swinging = false
var hookPoint = Vector2.ZERO
var tongue_tip = Vector2.ZERO

var IDLE = true
var EXTENDING = false
var HOOKED = false
var RETRACTING = false




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input(event):
		if event.is_action_pressed("Click"):
			_spit_out_tongue(get_global_mouse_position())
		elif event.is_action_released("Click"):
			_get_back_tongue()
pass

func _spit_out_tongue(target_pos: Vector2):
	if is_on_floor:
			var dir = (target_pos - global_position).normalized()
			apply_central_impulse(dir * 600)
	elif !is_on_floor and !is_swinging:
		tongue_tip = global_position
		IDLE = false
		EXTENDING = true
		hookPoint = target_pos
		is_swinging = true
	#elif !is_on_floor and is_swinging:
			#tongue.clear_points()
			#is_swinging = false
	pass
	
func _get_back_tongue():
	RETRACTING = true
	EXTENDING = false
	HOOKED = false
	is_swinging = false
	pass
 
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if(is_swinging):
		_update_tongue()
		var dir = (hookPoint - global_position).normalized()
		
		if(EXTENDING == true):
			tongue_tip += dir * 2700 * delta
			if(global_position.distance_to(tongue_tip) >= 700):
				EXTENDING = false
				RETRACTING = true
		ray.target_position = to_local(tongue_tip)
		ray.force_raycast_update()
		if(ray.is_colliding() and ray.get_collider().is_in_group("hookable")):
			hookPoint = ray.get_collision_point()
			EXTENDING = false
			HOOKED = true
		if(HOOKED):
			tongue_tip = hookPoint
			apply_central_force(dir * 2500)

	
	elif(!is_swinging):
		_update_tongue()
		IDLE = false
		EXTENDING = false
		HOOKED = false
		RETRACTING = true
		if(RETRACTING):
			tongue_tip = tongue_tip.move_toward(global_position, 4000 * delta)
		if(global_position.distance_to(tongue_tip) < 10):
			tongue.clear_points()
			RETRACTING = false
			IDLE = true
			tongue.clear_points()
	pass
	
	
func _update_tongue():
	tongue.clear_points()
	tongue.add_point(Vector2.ZERO)
	tongue.add_point(to_local(tongue_tip))
	
	pass

func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body != self  and !body.is_in_group("hookable")):
		is_swinging = false
		is_on_floor = true
		print("Floor = true")
	pass # Replace with function body.


func _on_area_2d_body_exited(body: Node2D) -> void:
	
	is_on_floor = false
	print("Floor = false")

	pass # Replace with function body.
