# Interno: {id}. Carga el progreso de @s (0 si es nuevo).
$execute store result score @s sm.valid run data get storage secret_milestones:stone p$(id).valid
# Si ya se le sumó lo que minó antes de que contaran las demás piedras (stone_1m/old)
$execute store success score @s sm.old run data get storage secret_milestones:stone p$(id).old
