# Interno: como el jugador golpeado (@s). Como item/chaos_sword/apply, con topes para el PvP (tramo 0 -> tramo 3):
#   1 Wither     II  5 s  ->  III  8 s   (ignora la armadura: III solo desde el tramo 2)
#   2 Náusea         7 s  ->      12 s
#   3 Ceguera        3 s  ->       6 s
#   4 Lentitud   II  5 s  ->  IV   8 s
#   5 Debilidad  I   6 s  ->  II   9 s
#   6 Hambre     XX  4 s  ->  XL   7 s   (gasta la saturación y la comida: corta la regeneración natural)
execute if score #ceff sm.calc matches 1 run function secret_milestones:item/chaos_sword/give {e:"wither",d:5,ds:1,dm:8,a:1,as:1,am:2}
execute if score #ceff sm.calc matches 2 run function secret_milestones:item/chaos_sword/give {e:"nausea",d:7,ds:2,dm:12,a:0,as:0,am:0}
execute if score #ceff sm.calc matches 3 run function secret_milestones:item/chaos_sword/give {e:"blindness",d:3,ds:1,dm:6,a:0,as:0,am:0}
execute if score #ceff sm.calc matches 4 run function secret_milestones:item/chaos_sword/give {e:"slowness",d:5,ds:1,dm:8,a:1,as:1,am:3}
execute if score #ceff sm.calc matches 5 run function secret_milestones:item/chaos_sword/give {e:"weakness",d:6,ds:1,dm:9,a:0,as:1,am:1}
execute if score #ceff sm.calc matches 6 run function secret_milestones:item/chaos_sword/give {e:"hunger",d:4,ds:1,dm:7,a:19,as:10,am:39}
# Colores: negro Wither, verde Náusea, gris Ceguera, celeste Lentitud, marrón Debilidad, verde oliva Hambre
execute if score #ceff sm.calc matches 1 at @s run particle minecraft:dust{color:[0.15,0.1,0.1],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
execute if score #ceff sm.calc matches 2 at @s run particle minecraft:dust{color:[0.33,0.62,0.2],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
execute if score #ceff sm.calc matches 3 at @s run particle minecraft:dust{color:[0.55,0.55,0.6],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
execute if score #ceff sm.calc matches 4 at @s run particle minecraft:dust{color:[0.5,0.7,0.9],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
execute if score #ceff sm.calc matches 5 at @s run particle minecraft:dust{color:[0.45,0.3,0.2],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
execute if score #ceff sm.calc matches 6 at @s run particle minecraft:dust{color:[0.35,0.45,0.15],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
