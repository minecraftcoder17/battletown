extends RigidBody2D
const ROT_SPEED = 70
const MOVE_SPEED = 2500
var speedmult = 1.4
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var inputrotation = Input.get_axis("Left", "Right")
	apply_torque(ROT_SPEED * inputrotation * -linear_velocity.rotated(-global_rotation).y)
	if Input.is_action_pressed("Up"):
		apply_force(MOVE_SPEED*Vector2(0,-1).rotated(global_rotation) * speedmult)
	elif Input.is_action_pressed("Backwards"):
		apply_force(MOVE_SPEED*Vector2(0,1).rotated(global_rotation) * speedmult)
