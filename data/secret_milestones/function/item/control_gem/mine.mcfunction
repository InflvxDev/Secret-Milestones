# Interno: como un ítem tirado. 1 si lo tiró el jugador marcado con sm.cgme
execute on origin if entity @s[tag=sm.cgme] run return 1
return fail
