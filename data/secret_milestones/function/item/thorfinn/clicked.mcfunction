# Interno: en el cultivo al que apunta el jugador. Si está maduro empieza la cadena; si no, avisa y no se lanza.
execute if function secret_milestones:gen/harvest_ripe summon minecraft:marker run return run function secret_milestones:item/thorfinn/origin
title @s actionbar {text:"Ese cultivo todavía no está maduro",color:"gold"}
