# Interno: como la víctima. Elige un efecto (#p) con peso, distinto de #e1 y #e2 (si no, vuelve a tirar).
# Jugadores: 1 Wither 30%, 6 Hambre 20%, 4 Lentitud 15%, 5 Debilidad 15%, 2 Náusea 10%, 3 Ceguera 10%.
# Mobs:      1 Wither 30%, 4 Lentitud 20%, 5 Veneno 20%, 3 Brillo + Debilidad 15%, 2 Levitación 15%.
execute store result score #r sm.calc run random value 1..100
execute if entity @s[type=minecraft:player] run function secret_milestones:item/chaos_sword/pick_player
execute unless entity @s[type=minecraft:player] run function secret_milestones:item/chaos_sword/pick_mob
execute if score #p sm.calc = #e1 sm.calc run return run function secret_milestones:item/chaos_sword/pick
execute if score #p sm.calc = #e2 sm.calc run return run function secret_milestones:item/chaos_sword/pick
