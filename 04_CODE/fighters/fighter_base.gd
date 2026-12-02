extends CharacterBody2D
class_name FighterBase

signal health_changed(current: int, maximum: int)
signal knocked_out
signal hit_received(amount: int)

@export_group("Movement")
@export var player_controlled := true
@export var player_prefix := "p1_"
@export var move_speed := 250.0
@export var jump_velocity := -420.0
@export var gravity := 1200.0
@export var max_health := 100
@export_range(0.0, 1.0) var guard_reduction := 0.65

var health: int
var facing := 1
var is_blocking := false
var is_ko := false
var hit_stun := 0.0
var external_move_direction := 0.0

func _ready() -> void:
	health = max_health
	health_changed.emit(health, max_health)

func _physics_process(delta: float) -> void:
	if is_ko:
		velocity = Vector2.ZERO
		return

	if not is_on_floor():
		velocity.y += gravity * delta

	if hit_stun > 0.0:
		hit_stun = maxf(0.0, hit_stun - delta)
		velocity.x = move_toward(velocity.x, 0.0, move_speed * 2.0 * delta)
	else:
		var direction := external_move_direction
		if player_controlled:
			direction = Input.get_axis(player_prefix + "left", player_prefix + "right")
			is_blocking = Input.is_action_pressed(player_prefix + "block")
			if Input.is_action_just_pressed(player_prefix + "jump") and is_on_floor():
				velocity.y = jump_velocity

		if absf(direction) > 0.01:
			facing = 1 if direction > 0.0 else -1
		velocity.x = direction * move_speed if not is_blocking else 0.0

	move_and_slide()

func set_external_move_direction(direction: float) -> void:
	external_move_direction = clampf(direction, -1.0, 1.0)

func receive_hit(amount: int, knockback: float, source_position: Vector2) -> void:
	if is_ko or amount <= 0:
		return
	var final_damage := amount
	if is_blocking:
		final_damage = maxi(1, roundi(amount * (1.0 - guard_reduction)))
	health = maxi(0, health - final_damage)
	hit_stun = 0.25
	var push_direction := signf(global_position.x - source_position.x)
	if is_zero_approx(push_direction):
		push_direction = -float(facing)
	velocity.x = push_direction * knockback
	hit_received.emit(final_damage)
	health_changed.emit(health, max_health)
	if health == 0:
		is_ko = true
		knocked_out.emit()

func heal(amount: int) -> void:
	if is_ko or amount <= 0:
		return
	health = mini(max_health, health + amount)
	health_changed.emit(health, max_health)

func reset_fighter() -> void:
	health = max_health
	velocity = Vector2.ZERO
	hit_stun = 0.0
	is_blocking = false
	is_ko = false
	health_changed.emit(health, max_health)
