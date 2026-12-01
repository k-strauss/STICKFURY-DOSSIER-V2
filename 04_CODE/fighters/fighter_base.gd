extends CharacterBody2D
class_name FighterBase
signal health_changed(current: int, maximum: int)
signal knocked_out
@export var max_health := 100
@export var move_speed := 280.0
@export var jump_velocity := -480.0
@export var gravity := 1200.0
@export var damage_multiplier := 1.0
var health := 100
var facing := 1
var is_blocking := false
var is_ko := false
var hit_stun := 0.0
func _ready() -> void:
 health=max_health
 health_changed.emit(health,max_health)
func _physics_process(delta: float) -> void:
 if is_ko: return
 if not is_on_floor(): velocity.y+=gravity*delta
 if hit_stun>0: hit_stun-=delta
 else:
  var direction=Input.get_axis("p1_left","p1_right")
  if direction!=0: facing=sign(direction)
  velocity.x=direction*move_speed if not is_blocking else 0
  if Input.is_action_just_pressed("p1_jump") and is_on_floor(): velocity.y=jump_velocity
 move_and_slide()
func receive_hit(amount: int, knockback: float, source_position: Vector2) -> void:
 if is_ko: return
 var dealt=roundi(amount*damage_multiplier)
 health=maxi(0,health-dealt)
 hit_stun=0.25
 velocity.x=sign(global_position.x-source_position)*knockback
 health_changed.emit(health,max_health)
 if health==0: is_ko=true; knocked_out.emit()
func heal(amount: int) -> void:
 health=min(max_health,health+amount); health_changed.emit(health,max_health)
