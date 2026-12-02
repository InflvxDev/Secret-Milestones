# Interno: @s soltó la Control Gem. Repone el stock de los aldeanos a 32 bloques que gastaron algún trade.
# Recarga: 5 min (6000 ticks) en tiempo del mundo, solo si repuso al menos uno. Si la cambias, cambia también
# el README.
execute store result score #now sm.calc run time query gametime
execute if score @s sm.cgcd > #now sm.calc run return run function secret_milestones:item/control_gem/wait
scoreboard players set #r sm.calc 0
execute at @s as @e[type=minecraft:villager,distance=..32] run function secret_milestones:item/control_gem/restock
execute if score #r sm.calc matches 0 at @s run playsound minecraft:entity.villager.ambient player @s ~ ~ ~ 0.6 1
execute if score #r sm.calc matches 0 run return run title @s actionbar {text:"Ningún aldeano cercano necesita reponer",color:"#2BD96B"}
scoreboard players operation @s sm.cgcd = #now sm.calc
scoreboard players add @s sm.cgcd 6000
title @s actionbar [{text:"Stock repuesto: ",color:"#2BD96B"},{score:{name:"#r",objective:"sm.calc"},color:"white"},{text:" aldeanos",color:"white"}]
execute at @s run playsound minecraft:entity.villager.celebrate player @a ~ ~ ~ 1 1
execute at @s run playsound minecraft:block.amethyst_block.resonate player @a ~ ~ ~ 1 1.2
# Una onda verde sale de @s hacia los aldeanos
execute at @s run particle minecraft:dust{color:[0.17,0.85,0.42],scale:1.0} ~ ~1 ~ 1.5 0.2 1.5 0 30
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.2 0.3 0.2 0.15 12
# Y el reloj que retrocede, en el suelo (item/control_gem/clock)
execute at @s run playsound minecraft:block.beacon.power_select player @a ~ ~ ~ 0.8 1.6
execute at @s summon minecraft:marker run function secret_milestones:item/control_gem/clock_new
