# Interno: como la víctima (@s). Le da el efecto número #ceff según el tramo del combo (#tier), con
# item/chaos_sword/give: d = segundos con tramo 0, ds = segundos más por tramo, dm = máximo de segundos,
# a = nivel con tramo 0 (0 = I), as = niveles que sube en el tramo 2 (y el doble en el 3), am = nivel máximo.
# Si ya tiene el efecto se acumula: al menos un nivel más que el que tiene (sin pasar de am).
# Jugadores: ver item/chaos_sword/apply_player. Mobs (tramo 0 -> tramo 3):
#   1 Wither       II  5 s  ->  IV  11 s          (no-muertos: Curación instantánea I -> II, a ellos les hace daño)
#   2 Levitación   I   2 s  ->  II   5 s
#   3 Brillo 10 s -> 25 s  +  Debilidad II 5 s -> III 11 s
#   4 Lentitud     III 4 s  ->  V   10 s
#   5 Veneno       II  4 s  ->  IV  10 s          (no-muertos: Curación instantánea, como el 1)
execute if entity @s[type=minecraft:player] run return run function secret_milestones:item/chaos_sword/apply_player
execute if score #ceff sm.calc matches 1 if entity @s[type=#minecraft:undead] run function secret_milestones:item/chaos_sword/give {e:"instant_health",d:1,ds:0,dm:1,a:0,as:1,am:1}
execute if score #ceff sm.calc matches 1 unless entity @s[type=#minecraft:undead] run function secret_milestones:item/chaos_sword/give {e:"wither",d:5,ds:2,dm:11,a:1,as:1,am:3}
execute if score #ceff sm.calc matches 2 run function secret_milestones:item/chaos_sword/give {e:"levitation",d:2,ds:1,dm:5,a:0,as:1,am:1}
execute if score #ceff sm.calc matches 3 run function secret_milestones:item/chaos_sword/give {e:"glowing",d:10,ds:5,dm:25,a:0,as:0,am:0}
execute if score #ceff sm.calc matches 3 run function secret_milestones:item/chaos_sword/give {e:"weakness",d:5,ds:2,dm:11,a:1,as:1,am:2}
execute if score #ceff sm.calc matches 4 run function secret_milestones:item/chaos_sword/give {e:"slowness",d:4,ds:2,dm:10,a:2,as:1,am:4}
execute if score #ceff sm.calc matches 5 if entity @s[type=#minecraft:undead] run function secret_milestones:item/chaos_sword/give {e:"instant_health",d:1,ds:0,dm:1,a:0,as:1,am:1}
execute if score #ceff sm.calc matches 5 unless entity @s[type=#minecraft:undead] run function secret_milestones:item/chaos_sword/give {e:"poison",d:4,ds:2,dm:10,a:1,as:1,am:3}
# Colores: negro Wither, blanco Levitación, amarillo Brillo, celeste Lentitud, verde oscuro Veneno
execute if score #ceff sm.calc matches 1 at @s run particle minecraft:dust{color:[0.15,0.1,0.1],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
execute if score #ceff sm.calc matches 2 at @s run particle minecraft:dust{color:[0.95,0.95,1.0],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
execute if score #ceff sm.calc matches 3 at @s run particle minecraft:dust{color:[1.0,0.85,0.2],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
execute if score #ceff sm.calc matches 4 at @s run particle minecraft:dust{color:[0.5,0.7,0.9],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
execute if score #ceff sm.calc matches 5 at @s run particle minecraft:dust{color:[0.3,0.45,0.1],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0 12
