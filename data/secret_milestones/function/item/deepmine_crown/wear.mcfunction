# Interno: cada tick, para quien lleva la DeepMine Crown puesta.
# Visión nocturna de 13 s renovada cada segundo: nunca baja de 10 s, así no parpadea.
# Al instante al ponérsela, y dura hasta 13 segundos más al quitársela.
execute unless score @s sm.crown matches 1.. run effect give @s minecraft:night_vision 13 0 true
execute if score #t sm.calc matches 0 run effect give @s minecraft:night_vision 13 0 true
# Inmune a la Oscuridad (Warden y sculk shrieker)
execute if predicate secret_milestones:has_darkness run function secret_milestones:item/deepmine_crown/ward
effect clear @s minecraft:darkness
scoreboard players set @s sm.crown 2
# Efecto al ponérsela o sacarla (si no la tenía desde hace 10 s)
execute unless score @s sm.wc matches 1.. run function secret_milestones:item/deepmine_crown/awaken
scoreboard players set @s sm.wc 200
# Puesta se ve con el asset del set (Secret-Milestones-RP); las piezas de antes se actualizan aquí
execute unless items entity @s armor.head *[minecraft:equippable={slot:"head",asset_id:"secret_milestones:milestone_set",equip_sound:"minecraft:item.armor.equip_netherite",shearing_sound:"minecraft:item.shears.snip"}] run item modify entity @s armor.head {type:"minecraft:set_components",components:{"minecraft:equippable":{slot:"head",asset_id:"secret_milestones:milestone_set",equip_sound:"minecraft:item.armor.equip_netherite",shearing_sound:"minecraft:item.shears.snip"}}}
