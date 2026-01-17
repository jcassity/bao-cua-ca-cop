class_name  SixSidedDie
extends RigidBody3D

@onready var sides_parent: Node3D = $Sides

@export var max_random_force: float = 50.0

var is_moving = false

func _physics_process(delta: float) -> void:
    is_moving = linear_velocity.length() > 0.01

func get_face():
    var highest_y: float
    var side: String

    for node in sides_parent.get_children():
        var node_y = node.global_transform.origin.y
        if highest_y == null or node_y > highest_y:
            highest_y = node_y
            side = node.name
    
    return side

func roll_dice():
    if is_moving:
        return
    
    var rng = RandomNumberGenerator.new()
    var random_direction = [-1, 1]
    var force = Vector3.ZERO

    force.x = rng.randi_range(300, max_random_force) * random_direction.pick_random()
    force.z = rng.randi_range(300, max_random_force) * random_direction.pick_random()

    apply_torque(force)
