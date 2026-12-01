# Interno: cada tick, para quien lleva los Dash Shadow puestos en survival o aventura.
# Dash: espacio dos veces seguidas (#dash_window ticks en load) con una tecla WASD apretada.
# Aquí solo se elige la dirección (sm.dgo) y el tramo de la cámara (sm.dpb): el empuje lo da
# el encantamiento secret_milestones:dash de los pantalones (enchantment/dash.json).
# Efecto al ponérsela o sacarla (si no la tenía desde hace 10 s)
execute unless score @s sm.wd matches 1.. run function secret_milestones:item/dash_shadow/awaken
scoreboard players set @s sm.wd 200
# Puesta se ve con el asset del set (Secret-Milestones-RP); las piezas de antes se actualizan aquí
execute unless items entity @s armor.legs *[minecraft:equippable={slot:"legs",asset_id:"secret_milestones:milestone_set",equip_sound:"minecraft:item.armor.equip_netherite",shearing_sound:"minecraft:item.shears.snip"}] run item modify entity @s armor.legs {type:"minecraft:set_components",components:{"minecraft:equippable":{slot:"legs",asset_id:"secret_milestones:milestone_set",equip_sound:"minecraft:item.armor.equip_netherite",shearing_sound:"minecraft:item.shears.snip"}}}
scoreboard players remove @s[scores={sm.dcd=1..}] sm.dcd 1
scoreboard players remove @s[scores={sm.dtap=1..}] sm.dtap 1
# Un dash por salto: se recarga al tocar el suelo
execute if predicate secret_milestones:on_ground run scoreboard players set @s sm.dair 0
# Solo cuenta cuando empieza a apretar el espacio: mantenerlo apretado no dashea
execute store success score #jk sm.calc if predicate secret_milestones:input/jump
execute if score #jk sm.calc matches 1 unless score @s sm.jprev matches 1 run function secret_milestones:item/dash_shadow/tap
scoreboard players operation @s sm.jprev = #jk sm.calc
