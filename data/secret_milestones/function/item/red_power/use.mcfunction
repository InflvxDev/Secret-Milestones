# Interno: @s mantiene el clic derecho con la RedKeyStone (advancement red_power_use, cada tick mientras la usa).
# Gira el bloque que mira; con el clic mantenido, de a un paso cada 5 ticks (sm.wcd).
advancement revoke @s only secret_milestones:red_power_use
execute if score @s sm.wcd matches 1.. run return 0
# En aventura no se pueden cambiar bloques
execute unless entity @s[gamemode=!adventure,gamemode=!spectator] run return 0
scoreboard players set @s sm.wcd 5
scoreboard players set #ray sm.calc 50
execute at @s anchored eyes positioned ^ ^ ^ run function secret_milestones:item/red_power/ray
