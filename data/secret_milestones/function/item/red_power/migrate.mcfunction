# Interno: @s tiene una RedKeyStone vieja (caña con zanahoria con el modelo de la antorcha, hasta esta versión).
# Se cambia por la llave nueva (reward/red_power), una por cada vieja.
execute store result score #n sm.calc run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{secret_milestones:"red_power"}]
execute if score #n sm.calc matches 1.. run function secret_milestones:item/red_power/migrate_give
