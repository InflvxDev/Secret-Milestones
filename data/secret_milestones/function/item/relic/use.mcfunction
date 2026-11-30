# Interno: @s mantiene el clic derecho con el Relicario (advancement relic_use, cada tick mientras lo usa).
# Abre la lista solo al empezar el clic.
advancement revoke @s only secret_milestones:relic_use
execute if score @s sm.ruse matches 1.. run return run scoreboard players set @s sm.ruse 2
scoreboard players set @s sm.ruse 2
execute if entity @s[gamemode=spectator] run return 0
function secret_milestones:item/relic/open
