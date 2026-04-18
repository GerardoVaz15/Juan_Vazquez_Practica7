extends CharacterBody3D

const SPEED = 2.0
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

# Esta variable guardará hacia dónde está caminando en este momento
var direccion = Vector3.ZERO

func _ready():
	# Cuando el NPC aparece, elige una dirección inicial
	cambiar_direccion()

func _physics_process(delta):
	# 1. Aplicar gravedad para que no flote
	if not is_on_floor():
		velocity.y -= gravity * delta

	# 2. Caminar en la dirección elegida
	velocity.x = direccion.x * SPEED
	velocity.z = direccion.z * SPEED

	# 3. Mover al personaje
	move_and_slide()

# Esta es la función que se conecta con tu Timer
func _on_timer_timeout():
	cambiar_direccion()

func cambiar_direccion():
	# Elegimos números al azar entre -1 y 1 para los ejes X y Z
	var x_al_azar = randf_range(-1.0, 1.0)
	var z_al_azar = randf_range(-1.0, 1.0)
	
	# Creamos la nueva dirección y la "normalizamos" (para que no vaya más rápido en diagonal)
	direccion = Vector3(x_al_azar, 0, z_al_azar).normalized()
