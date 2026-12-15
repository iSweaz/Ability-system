# ennemi_poursuite.gd  (attaché à Ennemie)
extends Ennemies

@export var target: Node3D
@export var turn_speed: float = 8.0
@export var speed: float = 0


func _ready() -> void:
	if target == null:
		target = get_node("../player")


func _physics_process(delta: float) -> void:
	if target == null:
		return
	var to_target: Vector3 = target.global_position - global_position
	to_target.y = 0.0
	var distance := to_target.length()

	var direction := to_target.normalized()
	
	if(distance >= 5) :
		global_position += direction * get_speed() * delta

	var target_angle := atan2(-direction.x, -direction.z)
	rotation.y = lerp_angle(rotation.y, target_angle, turn_speed * delta)
	
