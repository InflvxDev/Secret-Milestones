# Interno: @s hizo clic derecho con TheMasterKey (advancement master_key_use). En una bóveda activa llega por
# item_used_on_block (la bóveda la rechaza como llave); al aire o en una bóveda inactiva, por using_item.
# Mientras mantiene el clic llega cada tick o cada 4: solo actúa al empezar el clic.
advancement revoke @s only secret_milestones:master_key_use
execute if score @s sm.mkuse matches 1.. run return run scoreboard players set @s sm.mkuse 5
scoreboard players set @s sm.mkuse 5
execute if entity @s[gamemode=spectator] run return 0
scoreboard players set #ray sm.calc 0
execute at @s anchored eyes positioned ^ ^ ^ run function secret_milestones:item/master_key/ray
