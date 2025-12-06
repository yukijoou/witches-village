extends Camera3D

const CAMERA_MOTION_MULTIPLIER = 1.0 / 20


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var direction = Input.get_vector("camera_left", "camera_right", "camera_down", "camera_up")
	position.z -= (direction.y * 2 * CAMERA_MOTION_MULTIPLIER) + (direction.x * CAMERA_MOTION_MULTIPLIER)
	position.x += (direction.x * CAMERA_MOTION_MULTIPLIER) - (direction.y * 2 * CAMERA_MOTION_MULTIPLIER)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("camera_zoom_in"):
		size -= 0.5
	if event.is_action_pressed("camera_zoom_out"):
		size += 0.5
