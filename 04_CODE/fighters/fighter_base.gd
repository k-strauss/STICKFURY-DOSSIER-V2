extends CharacterBody2D

@export var max_health: int = 100
@export var move_speed: float = 260.0
@export var jump_velocity: float = -420.0
var health: int
var facing: int = 1
var is_blocking: bool = false

func _ready() -> void:
    health = max_health

func apply_damage(amount: int) -> void:
    if is_blocking:
        amount = int(amount * 0.25)
    health = max(0, health - max(amount, 0))
    if health == 0:
        set_physics_process(false)

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y += ProjectSettings.get_setting("physics/2d/default_gravity") * delta
    var direction := Input.get_axis("move_left", "move_right")
    velocity.x = direction * move_speed
    if direction != 0:
        facing = sign(direction)
    if Input.is_action_just_pressed("jump") and is_on_floor():
        velocity.y = jump_velocity
    is_blocking = Input.is_action_pressed("block")
    move_and_slide()
