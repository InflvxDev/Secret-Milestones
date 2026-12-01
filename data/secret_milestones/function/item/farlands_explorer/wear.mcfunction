# Interno: cada tick, para quien lleva las Farlands Explorer puestas.
# Velocidad II: al instante al ponérselas, y se renueva cada segundo. Dura hasta 3 segundos más al quitarlas.
execute unless score @s sm.worn matches 1.. run effect give @s minecraft:speed 3 1 true
execute if score #t sm.calc matches 0 run effect give @s minecraft:speed 3 1 true
scoreboard players set @s sm.worn 2
# Efecto al ponérsela o sacarla (si no la tenía desde hace 10 s)
execute unless score @s sm.wf matches 1.. run function secret_milestones:item/farlands_explorer/awaken
scoreboard players set @s sm.wf 200
# Al correr deja una estela leve de su color
execute if predicate secret_milestones:sprinting at @s run particle minecraft:dust{color:[0.33,1.0,1.0],scale:0.6} ~ ~0.1 ~ 0.15 0 0.15 0 1
