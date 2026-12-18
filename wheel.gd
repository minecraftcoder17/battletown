extends RigidBody2D
const ROT_SPEED = 70
const MOVE_SPEED = 2500
var speedmult = 1.4
@export var leftright = -1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var inputrotation = Input.get_axis("Left", "Right")
	apply_force(-MOVE_SPEED*Vector2(0,-1).rotated(get_parent().global_rotation) * leftright * inputrotation)
	if Input.is_action_pressed("Up"):
		apply_force(MOVE_SPEED*Vector2(0,-1).rotated(get_parent().global_rotation) * speedmult)
	elif Input.is_action_pressed("Backwards"):
		apply_force(MOVE_SPEED*Vector2(0,1).rotated(get_parent().global_rotation) * speedmult)
