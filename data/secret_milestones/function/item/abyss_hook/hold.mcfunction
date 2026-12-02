# Interno: cada tick, para quien pesca con el Anzuelo del Abismo (en la mano principal, o en la segunda sin otra
# caña en la principal). Las cañas de antes reciben el encantamiento del gancho, y su corcho se clava donde choca.
execute if items entity @s weapon.mainhand minecraft:fishing_rod[minecraft:custom_data~{secret_milestones:"abyss_hook"}] unless items entity @s weapon.mainhand minecraft:fishing_rod[minecraft:enchantments~[{enchantments:"secret_milestones:grapple"}]] run item modify entity @s weapon.mainhand {type:"minecraft:set_enchantments",enchantments:{"secret_milestones:grapple":1}}
execute if items entity @s weapon.offhand minecraft:fishing_rod[minecraft:custom_data~{secret_milestones:"abyss_hook"}] unless items entity @s weapon.offhand minecraft:fishing_rod[minecraft:enchantments~[{enchantments:"secret_milestones:grapple"}]] run item modify entity @s weapon.offhand {type:"minecraft:set_enchantments",enchantments:{"secret_milestones:grapple":1}}
tag @s add sm.abme
scoreboard players operation #own sm.calc = @s sm.id
execute as @e[type=minecraft:fishing_bobber,tag=!sm.gs,distance=..40] if function secret_milestones:item/abyss_hook/mine at @s run function secret_milestones:item/abyss_hook/fly
tag @s remove sm.abme
