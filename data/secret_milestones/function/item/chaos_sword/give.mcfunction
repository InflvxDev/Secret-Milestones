# Interno (macro): como la víctima. Le da el efecto $(e) según el tramo del combo (#tier). Ver item/chaos_sword/apply.
# Duración: d + ds × tramo, como mucho dm (y nunca menos de lo que ya le quedaba de ese efecto).
$scoreboard players set #d sm.calc $(d)
$scoreboard players set #x sm.calc $(ds)
scoreboard players operation #x sm.calc *= #tier sm.calc
scoreboard players operation #d sm.calc += #x sm.calc
$scoreboard players set #x sm.calc $(dm)
scoreboard players operation #d sm.calc < #x sm.calc
$execute store result score #x sm.calc run data get entity @s active_effects[{id:"minecraft:$(e)"}].duration 0.05
scoreboard players operation #d sm.calc > #x sm.calc
# Nivel: a, +as en el tramo 2, +2×as en el tramo 3. Acumulación: si ya lo tiene, al menos un nivel más. Como mucho am.
$scoreboard players set #a sm.calc $(a)
$execute if score #tier sm.calc matches 2 run scoreboard players add #a sm.calc $(as)
$execute if score #tier sm.calc matches 3 run scoreboard players add #a sm.calc $(as)
$execute if score #tier sm.calc matches 3 run scoreboard players add #a sm.calc $(as)
$execute store result score #x sm.calc run data get entity @s active_effects[{id:"minecraft:$(e)"}].amplifier
scoreboard players add #x sm.calc 1
$execute if data entity @s active_effects[{id:"minecraft:$(e)"}] run scoreboard players operation #a sm.calc > #x sm.calc
$scoreboard players set #x sm.calc $(am)
scoreboard players operation #a sm.calc < #x sm.calc
$data modify storage secret_milestones:tmp chaos set value {e:"$(e)"}
execute store result storage secret_milestones:tmp chaos.d int 1 run scoreboard players get #d sm.calc
execute store result storage secret_milestones:tmp chaos.a int 1 run scoreboard players get #a sm.calc
# Se quita antes para que el nuevo siempre entre (vanilla no deja bajar la duración de un efecto del mismo nivel)
$effect clear @s minecraft:$(e)
function secret_milestones:item/chaos_sword/give_now with storage secret_milestones:tmp chaos
