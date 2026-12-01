# Interno: cada tick, para quien tiene la Control Gem en la mano (principal o secundaria).
# Héroe de la aldea V (el máximo de vanilla): al instante al sacarla, y se renueva cada segundo. Los aldeanos
# calculan el descuento al abrir la tienda, así que hay que tenerla en la mano al abrirla.
execute unless score @s sm.cgheld matches 1.. run effect give @s minecraft:hero_of_the_village 3 4 true
execute if score #t sm.calc matches 0 run effect give @s minecraft:hero_of_the_village 3 4 true
scoreboard players set @s sm.cgheld 2
# Efecto al ponérsela o sacarla (si no la tenía desde hace 10 s)
execute unless score @s sm.wg matches 1.. run function secret_milestones:item/control_gem/awaken
scoreboard players set @s sm.wg 200
