# Interno: cada tick, para quien lleva la Aegis Heart puesta.
# Resistencia II: al instante al ponérsela, y se renueva cada segundo. Dura hasta 3 segundos más al quitársela.
execute unless score @s sm.aworn matches 1.. run effect give @s minecraft:resistance 3 1 true
execute if score #t sm.calc matches 0 run effect give @s minecraft:resistance 3 1 true
scoreboard players set @s sm.aworn 2
# Efecto al ponérsela o sacarla (si no la tenía desde hace 10 s)
execute unless score @s sm.wa matches 1.. run function secret_milestones:item/aegis_heart/awaken
scoreboard players set @s sm.wa 200
# Puesta se ve con el asset del set (Secret-Milestones-RP); las piezas de antes se actualizan aquí
execute unless items entity @s armor.chest *[minecraft:equippable={slot:"chest",asset_id:"secret_milestones:milestone_set",equip_sound:"minecraft:item.armor.equip_netherite",shearing_sound:"minecraft:item.shears.snip"}] run item modify entity @s armor.chest {type:"minecraft:set_components",components:{"minecraft:equippable":{slot:"chest",asset_id:"secret_milestones:milestone_set",equip_sound:"minecraft:item.armor.equip_netherite",shearing_sound:"minecraft:item.shears.snip"}}}
# Inmune al efecto Wither (del Wither y del wither skeleton): se quita al instante, como la Oscuridad con la DeepMine Crown.
execute if predicate secret_milestones:has_wither run function secret_milestones:item/aegis_heart/ward
effect clear @s minecraft:wither
