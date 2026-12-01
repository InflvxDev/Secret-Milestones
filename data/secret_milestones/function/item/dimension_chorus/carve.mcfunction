# Interno: {b}. No hubo dónde aterrizar cerca del destino: hace aquí un hueco seguro, como el portal de vanilla
# cuando no encuentra lugar. Tapa con b la lava y el fuego de alrededor, rompe los 2 bloques del hueco (sueltan
# lo suyo, como al minarlos) y pone un piso de b si el de abajo no sirve.
$fill ~-1 ~-1 ~-1 ~1 ~2 ~1 $(b) replace #secret_milestones:chorus_hazard
fill ~ ~ ~ ~ ~1 ~ minecraft:air destroy
$execute if block ~ ~-1 ~ #secret_milestones:chorus_unsafe run setblock ~ ~-1 ~ $(b)
function secret_milestones:item/dimension_chorus/land
