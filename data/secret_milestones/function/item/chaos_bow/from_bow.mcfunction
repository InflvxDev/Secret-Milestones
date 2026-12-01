# Interno: como una flecha. 1 si la disparó un jugador con el Españita Chaos Bow
execute on origin if entity @s[type=minecraft:player] if items entity @s weapon.mainhand minecraft:bow[minecraft:custom_data~{secret_milestones:"chaos_bow"}] run return 1
execute on origin if entity @s[type=minecraft:player] unless items entity @s weapon.mainhand minecraft:bow if items entity @s weapon.offhand minecraft:bow[minecraft:custom_data~{secret_milestones:"chaos_bow"}] run return 1
return fail
