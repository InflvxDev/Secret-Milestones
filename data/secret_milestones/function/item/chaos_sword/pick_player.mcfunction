# Interno: ver item/chaos_sword/pick. #r es un número del 1 al 100.
execute if score #r sm.calc matches 1..30 run scoreboard players set #p sm.calc 1
execute if score #r sm.calc matches 31..50 run scoreboard players set #p sm.calc 6
execute if score #r sm.calc matches 51..65 run scoreboard players set #p sm.calc 4
execute if score #r sm.calc matches 66..80 run scoreboard players set #p sm.calc 5
execute if score #r sm.calc matches 81..90 run scoreboard players set #p sm.calc 2
execute if score #r sm.calc matches 91..100 run scoreboard players set #p sm.calc 3
