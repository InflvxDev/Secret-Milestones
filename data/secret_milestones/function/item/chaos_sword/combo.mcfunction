# Interno: como el jugador que pegó con la espada. Lleva su combo (sm.combo): golpes seguidos que acertó.
# - Cada golpe suma 1, si pasaron al menos #combo_gap ticks desde el último que sumó. Más rápido (spamear clic,
#   o los golpes del Barrido del mismo tajo) no suma: solo cuentan los golpes bien cargados.
# - Si pasan más de #combo_window ticks sin acertar un golpe que sume, el combo vuelve a empezar.
#   (Minecraft no avisa de los golpes al aire: fallar es dejar pasar ese tiempo sin acertar.)
# - Recibir golpes NO lo baja: en un intercambio de golpes los dos suben su combo.
# Tramo #tier: 0 con 1-2 golpes, 1 con 3-4, 2 con 5-6, 3 con 7 o más (item/chaos_sword/tier).
execute unless score @s sm.clast matches -2147483648.. run scoreboard players set @s sm.clast -100000
execute store result score #now sm.calc run time query gametime
scoreboard players operation #dt sm.calc = #now sm.calc
scoreboard players operation #dt sm.calc -= @s sm.clast
execute if score #dt sm.calc < #combo_gap sm.calc run return run function secret_milestones:item/chaos_sword/tier
execute if score #dt sm.calc > #combo_window sm.calc run scoreboard players set @s sm.combo 0
scoreboard players add @s sm.combo 1
execute if score @s sm.combo matches 100.. run scoreboard players set @s sm.combo 99
scoreboard players operation @s sm.clast = #now sm.calc
function secret_milestones:item/chaos_sword/tier
execute if score @s sm.combo matches 2.. run function secret_milestones:item/chaos_sword/hud
