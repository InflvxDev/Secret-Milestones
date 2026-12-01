# Interno: cada tick, para quien lleva los Dash Shadow puestos (también en creativo, a diferencia de wear: el dash
# no va en creativo, pero cómo se ven puestos sí). Puestos se ven con el asset del set (Secret-Milestones-RP);
# los de antes se actualizan aquí.
execute unless items entity @s armor.legs *[minecraft:equippable={slot:"legs",asset_id:"secret_milestones:milestone_set",equip_sound:"minecraft:item.armor.equip_netherite",shearing_sound:"minecraft:item.shears.snip"}] run item modify entity @s armor.legs {type:"minecraft:set_components",components:{"minecraft:equippable":{slot:"legs",asset_id:"secret_milestones:milestone_set",equip_sound:"minecraft:item.armor.equip_netherite",shearing_sound:"minecraft:item.shears.snip"}}}
