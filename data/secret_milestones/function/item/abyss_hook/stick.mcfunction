# Interno: el corcho (@s) de #own se clava aquí. Lo sostiene un marker (sm.ga) hasta que se recoge el sedal.
tag @s add sm.gs
scoreboard players operation @s sm.id = #own sm.calc
execute unless entity @s[nbt={OnGround:1b}] run data modify entity @s Motion set value [0.0d,0.03d,0.0d]
execute summon minecraft:marker run function secret_milestones:item/abyss_hook/anchor_new
playsound minecraft:block.chain.place block @a ~ ~ ~ 0.8 1.3
playsound minecraft:entity.fishing_bobber.splash block @a ~ ~ ~ 0.3 1.8
particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0.2 8
particle minecraft:nautilus ~ ~ ~ 0.1 0.1 0.1 0.3 6
