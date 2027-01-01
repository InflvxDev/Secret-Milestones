# Interno: una línea por hito.
# Se usa @e y no @a para saltar a los muertos: obtienen al reaparecer.
scoreboard players set #t sm.calc 0
# Cada 5 segundos #t5 vale 0 (para la Regeneración del Kars Totem)
scoreboard players add #t5 sm.calc 1
execute if score #t5 sm.calc matches 5.. run scoreboard players set #t5 sm.calc 0
execute as @a unless score @s sm.named matches 1 run function secret_milestones:player/register
# Hito 10: lo colocado solo se anota para el panel
function secret_milestones:gen/stone_placed
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.valid=1000000..}] run function secret_milestones:milestone/stone_1m/check
# Hito 3: el hambre solo mata en Difícil (#diff = 3), y solo ahí se pide (lo mira check_run)
execute store result score #diff sm.calc run difficulty
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.death=1..}] if score @s sm.death >= #death_goal sm.calc run function secret_milestones:milestone/death_all/check
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.bow=1..}] if score @s sm.bow >= #bow_goal sm.calc run function secret_milestones:milestone/bow_all/check
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.debris=5904..}] run function secret_milestones:milestone/debris_beacon/check
# Hito 1: la meta era 500 y ahora es 400. Quien ya estaba entre 400 y 499 no recibe el premio al actualizar,
# sino al abrir su próximo cofre (tag sm.lootok, de loot_500/on_open_run): así no se nota el cambio.
execute as @e[type=minecraft:player,gamemode=!spectator,tag=sm.lootok,scores={sm.loot=400..499}] run function secret_milestones:milestone/loot_500/check
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.loot=500..}] run function secret_milestones:milestone/loot_500/check
# Hito 4: bóvedas
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.vn=100..,sm.vo=30..}] run function secret_milestones:milestone/vault_open/check
# Hito 16: aldeanos
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.vgt=20000..,sm.vgc=200..,sm.vgk=1000..}] run function secret_milestones:milestone/villager_deal/check
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.fish=500..}] run function secret_milestones:milestone/treasure_500/check
# Hito 9: primero se suma lo crafteado
execute as @a run function secret_milestones:milestone/redstone_1000/tally
# RedKeyStone: la vieja (caña con zanahoria) se cambia por la llave
execute as @a if items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{secret_milestones:"red_power"}] run function secret_milestones:item/red_power/migrate
execute as @a if items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{secret_milestones:"red_power"}] run function secret_milestones:item/red_power/migrate
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.red=1..}] if score @s sm.red >= #red_goal sm.calc run function secret_milestones:milestone/redstone_1000/check
# Hito 22: morir reinicia la cuenta. Solo suma el tiempo vivo en survival o aventura.
execute as @a[scores={sm.died=1..}] run function secret_milestones:milestone/life_1000/died
execute as @e[type=minecraft:player,gamemode=!spectator,gamemode=!creative] run function secret_milestones:milestone/life_1000/alive
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.life=1..}] if score @s sm.life >= #life_goal sm.calc run function secret_milestones:milestone/life_1000/check
# Hito 8: lo colocado solo se anota para el panel
function secret_milestones:gen/log_placed
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.log=100000..}] run function secret_milestones:milestone/log_100k/check
# Hito 19: lo colocado solo se anota para el panel
function secret_milestones:gen/deep_placed
# Hito 18: menas de piedra
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.ore=1..}] if score @s sm.ore >= #ore_goal sm.calc run function secret_milestones:milestone/ore_mine/check
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.deep=1..}] if score @s sm.deep >= #deep_goal sm.calc run function secret_milestones:milestone/deep_mine/check
# Hito 6: lo colocado solo se anota para el panel
function secret_milestones:gen/soil_placed
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.soil=250000..}] run function secret_milestones:milestone/soil_250k/check
# Hito 14: primero se guarda lo sumado en el último segundo. Metas: 300 km agachado y 1000 km corriendo (en cm), y 100.000 saltos.
execute as @a[tag=sm.msave] run function secret_milestones:milestone/movement/save
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.mc=30000000..,sm.ms=100000000..,sm.mj=100000..}] run function secret_milestones:milestone/movement/check
# Hito 17: el daño se suma al recibirlo (advancements hurt_*). Metas en décimas de vida:
# 50.000 corazones de golpes, 25.000 de proyectiles, 10.000 de explosiones, 10.000 de fuego y lava y 5.000 de jefes.
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.hmel=1000000..,sm.hpro=500000..,sm.hexp=200000..,sm.hfir=200000..,sm.hbos=100000..}] run function secret_milestones:milestone/hurt/check
# Hito 7: el Nether no cuenta (sus coordenadas valen x8). En creativo no suma.
execute as @e[type=minecraft:player,gamemode=!spectator,gamemode=!creative] at @s unless dimension minecraft:the_nether run function secret_milestones:milestone/farlands/scan
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.far=1..}] if score @s sm.far >= #farlands sm.calc run function secret_milestones:milestone/farlands/check
# Hito 12: cosechar cultivos maduros
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.harv=1..}] if score @s sm.harv >= #harvest_goal sm.calc run function secret_milestones:milestone/harvest/check
# Hito 15: primero se suma lo comido
execute as @a run function secret_milestones:milestone/feast_500/tally
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.food=1..}] if score @s sm.food >= #food_goal sm.calc run function secret_milestones:milestone/feast_500/check
# Hito 21: el bioma y las estructuras donde está cada uno. En creativo y espectador no suma.
execute as @e[type=minecraft:player,gamemode=!spectator,gamemode=!creative] at @s run function secret_milestones:gen/explore_scan
execute as @e[type=minecraft:player,gamemode=!spectator,scores={sm.exp=1..}] if score @s sm.exp >= #explore_goal sm.calc run function secret_milestones:milestone/explore_all/check
# Hito 20: va al final para que, si una pieza se obtiene en este segundo, la espada llegue en el mismo
execute as @e[type=minecraft:player,gamemode=!spectator] run function secret_milestones:milestone/armor_set/check
# Hito 13: igual, con las 4 herramientas
execute as @e[type=minecraft:player,gamemode=!spectator] run function secret_milestones:milestone/tool_set/check
# Hito 23: después de la espada y el mazo, para que si uno se obtiene en este segundo el tridente llegue en el mismo
execute as @e[type=minecraft:player,gamemode=!spectator] run function secret_milestones:milestone/weapon_set/check
# Hito 24: al final de todo, para que si el último hito se obtiene en este segundo el platino llegue en el mismo
execute as @e[type=minecraft:player,gamemode=!spectator] run function secret_milestones:milestone/platinum/check
