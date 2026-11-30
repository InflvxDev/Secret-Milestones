# Interno: suma una "colocada que ya no está" en la zona del jugador (sin saber de qué mena: la gasta la
# primera mena que se mine en la zona)
execute at @s align xyz summon minecraft:marker run function secret_milestones:milestone/debris_beacon/locate
function secret_milestones:milestone/ore_mark/orphan_add with storage secret_milestones:tmp pl
