# Interno: {id, d, s, x, y, z}. k = 1b si el chunk ya estaba forzado (por un admin u otro viaje): ese no se libera.
$execute in $(d) store success storage secret_milestones:tmp ch.k byte 1 run forceload query $(x) $(z)
$execute in $(d) run forceload add $(x) $(z)
data modify storage secret_milestones:chorus wait append from storage secret_milestones:tmp ch
# Ticks que espera a que cargue: menos que la recarga, así un jugador nunca tiene dos viajes a la vez
scoreboard players set @s sm.chw 160
