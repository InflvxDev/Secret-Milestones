# Interno: cada tick después de comer la Fruta Interdimensional (sm.csync, lo pone gen/chorus_refill). Como el
# Eternal Feast (item/eternal_feast/sync): el cliente a veces se queda viendo la mano vacía aunque en el servidor ya
# volvió; a los 4 y a los 20 ticks se le cambia un dato oculto para que el servidor se la vuelva a mandar.
scoreboard players remove @s sm.csync 1
execute if score @s sm.csync matches 16 if items entity @s weapon.mainhand minecraft:chorus_fruit[minecraft:custom_data~{secret_milestones:"dimension_chorus"}] run item modify entity @s weapon.mainhand {type:"minecraft:set_custom_data",tag:{sync:1b}}
execute if score @s sm.csync matches 16 if items entity @s weapon.offhand minecraft:chorus_fruit[minecraft:custom_data~{secret_milestones:"dimension_chorus"}] run item modify entity @s weapon.offhand {type:"minecraft:set_custom_data",tag:{sync:1b}}
execute if score @s sm.csync matches 0 if items entity @s weapon.mainhand minecraft:chorus_fruit[minecraft:custom_data~{secret_milestones:"dimension_chorus"}] run item modify entity @s weapon.mainhand {type:"minecraft:set_custom_data",tag:{sync:0b}}
execute if score @s sm.csync matches 0 if items entity @s weapon.offhand minecraft:chorus_fruit[minecraft:custom_data~{secret_milestones:"dimension_chorus"}] run item modify entity @s weapon.offhand {type:"minecraft:set_custom_data",tag:{sync:0b}}
