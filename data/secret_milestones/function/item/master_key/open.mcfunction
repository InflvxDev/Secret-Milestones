# Interno: @s abre con TheMasterKey la bóveda de aquí (el centro del bloque). No la marca como abierta: si
# nunca la abrió, todavía puede abrirla con una llave normal (y eso sí suma al hito).
# Recarga: 5 min después de una bóveda normal y 10 después de una ominosa, en tiempo del mundo (sigue
# corriendo aunque @s se desconecte). Si la cambias, cambia también el README.
execute store result score #now sm.calc run time query gametime
execute if score @s sm.mkcd > #now sm.calc run return run function secret_milestones:item/master_key/wait
# El botín es el de esa bóveda (config.loot_table); si no lo guarda, es el de vanilla
data modify storage secret_milestones:tmp mk set value {t:"minecraft:chests/trial_chambers/reward"}
data modify storage secret_milestones:tmp mk.t set from block ~ ~ ~ config.loot_table
function secret_milestones:item/master_key/loot with storage secret_milestones:tmp mk
scoreboard players operation @s sm.mkcd = #now sm.calc
execute if block ~ ~ ~ minecraft:vault[ominous=true] run scoreboard players add @s sm.mkcd 12000
execute if block ~ ~ ~ minecraft:vault[ominous=false] run scoreboard players add @s sm.mkcd 6000
# Mientras recarga, la llave se ve apagada (cd:1b, con Secret-Milestones-RP)
function secret_milestones:gen/cd/master_key_on
# La llave entra, la bóveda despierta (más grave y pesada la ominosa) y se abre
playsound minecraft:block.vault.insert_item block @a ~ ~ ~ 1 0.9
execute if block ~ ~ ~ minecraft:vault[ominous=true] run playsound minecraft:block.trial_spawner.ominous_activate block @a ~ ~ ~ 0.6 1.2
execute if block ~ ~ ~ minecraft:vault[ominous=false] run playsound minecraft:block.vault.activate block @a ~ ~ ~ 0.8 1
playsound minecraft:block.vault.open_shutter block @a ~ ~ ~ 1 1
playsound minecraft:block.vault.eject_item block @a ~ ~ ~ 1 1
execute if block ~ ~ ~ minecraft:vault[ominous=true] run particle minecraft:trial_spawner_detection_ominous ~ ~0.6 ~ 0.3 0.2 0.3 0 25
execute if block ~ ~ ~ minecraft:vault[ominous=false] run particle minecraft:trial_spawner_detection ~ ~0.6 ~ 0.3 0.2 0.3 0 25
execute if block ~ ~ ~ minecraft:vault[ominous=true] run particle minecraft:soul_fire_flame ~ ~0.3 ~ 0.3 0.3 0.3 0.02 10
execute if block ~ ~ ~ minecraft:vault[ominous=false] run particle minecraft:small_flame ~ ~0.3 ~ 0.3 0.3 0.3 0.02 10
