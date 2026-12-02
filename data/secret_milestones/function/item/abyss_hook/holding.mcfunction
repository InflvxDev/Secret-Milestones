# Interno: 1 si @s pesca con el Anzuelo del Abismo: en la mano principal, o en la segunda sin otra caña en la
# principal (la caña que usa el juego)
execute if items entity @s weapon.mainhand minecraft:fishing_rod[minecraft:custom_data~{secret_milestones:"abyss_hook"}] run return 1
execute unless items entity @s weapon.mainhand minecraft:fishing_rod if items entity @s weapon.offhand minecraft:fishing_rod[minecraft:custom_data~{secret_milestones:"abyss_hook"}] run return 1
return fail
