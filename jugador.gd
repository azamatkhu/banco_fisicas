extends RigidBody2D
class_name Jugador

@export var impulso_mover: float = 10.0
@export var impulso_saltar: float = 250.0

var saltando: bool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if linear_velocity.y <= 0:
		saltando = false
	
	if Input.is_action_pressed("right"):
		self.apply_central_impulse(Vector2(impulso_mover, 0.0))
	elif Input.is_action_pressed("left"):
		self.apply_central_impulse(Vector2(-impulso_mover, 0.0))	
		
		
	if Input.is_action_just_pressed("up"):
		if !saltando:
			saltando = true
			self.apply_central_impulse(Vector2.UP * impulso_saltar)		


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("obstacles"):
		queue_free()
		$"../Label".show()
