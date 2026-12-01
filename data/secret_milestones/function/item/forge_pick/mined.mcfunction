# Interno: @s minó bloques con un pico de netherita en este tick. Si era la Forge Pick, lo que salió fundido
# (tags/item/forge_out, lo genera tools/generate.py) sale humeando, y suena un siseo de metal al rojo
# (como mucho cada medio segundo, para que minar seguido no sea un ruido constante).
scoreboard players reset @s sm.fpu
execute unless items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:custom_data~{secret_milestones:"forge_pick"}] run return 0
scoreboard players set #fhot sm.calc 0
execute as @e[type=minecraft:item,distance=..7] unless data entity @s Thrower if data entity @s {Age:0s} if items entity @s contents #secret_milestones:forge_out at @s run function secret_milestones:item/forge_pick/hot
execute as @e[type=minecraft:item,distance=..7] unless data entity @s Thrower if data entity @s {Age:1s} if items entity @s contents #secret_milestones:forge_out at @s run function secret_milestones:item/forge_pick/hot
execute if score #fhot sm.calc matches 0 run return 0
execute if score @s sm.fpcd matches 1.. run return 0
scoreboard players set @s sm.fpcd 10
playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.15 1.8
playsound minecraft:block.blastfurnace.fire_crackle player @a ~ ~ ~ 0.5 1.2
