# Interno: @s es un corcho, en su posición. 1 si está metido en otra entidad (la enganchó). Su dueño no cuenta
# (sm.abme, mientras item/abyss_hook/hold lo revisa): el corcho clavado a sus pies no lo engancha.
execute positioned ~-0.15 ~-0.15 ~-0.15 if entity @e[type=!minecraft:fishing_bobber,type=!minecraft:marker,type=!minecraft:item_display,tag=!sm.abme,dx=0.3,dy=0.3,dz=0.3] run return 1
return fail
