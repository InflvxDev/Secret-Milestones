# Jugador nuevo o que volvió a entrar
execute as @a unless score @s sm.leave matches 0 run function secret_milestones:player/login

# Botones del panel de admin (van por /trigger, así no sale la confirmación de comandos)
execute as @a[scores={sm.admin=1..}] run function secret_milestones:admin/trigger
execute as @a[tag=sm.admin] run function secret_milestones:admin/session

# Hito 10: lo minado antes de que contaran las demás piedras, una vez por jugador (uno por tick, para repartir el trabajo)
execute as @a[scores={sm.old=0},limit=1] run function secret_milestones:milestone/stone_1m/old
# Solo corre para quien minó o colocó piedra en este tick
function secret_milestones:gen/stone_mined
execute as @a[scores={sm.placed=1..}] run function secret_milestones:milestone/stone_1m/on_place
execute as @a[scores={sm.mined=1..}] run function secret_milestones:milestone/stone_1m/on_mine
# Hito 11: solo corre para quien minó debris en este tick
execute as @a[scores={sm.dmined=1..}] run function secret_milestones:milestone/debris_beacon/on_mine
# Hito 8: solo corre para quien taló troncos en este tick (y ahí el Woodozer tala el árbol)
function secret_milestones:gen/log_mined
execute as @a[scores={sm.lmined=1..}] run function secret_milestones:milestone/log_100k/on_mine
# Hito 19: solo corre para quien minó deepslate, tuff o menas de deepslate en este tick
function secret_milestones:gen/deep_mined
# Hito 18: solo corre para quien minó menas de piedra en este tick
function secret_milestones:gen/ore_mined
# Hito 6: solo corre para quien excavó bloques blandos en este tick (y ahí atrae la Terra Magnet)
function secret_milestones:gen/soil_mined
execute as @a[scores={sm.smined=1..}] run function secret_milestones:milestone/soil_250k/on_mine
# Hito 12: solo corre para quien cosechó en este tick (mira lo que soltó para saber si estaba maduro)
function secret_milestones:gen/harvest_mined
# Hito 14: cada tick, para revisar qué teclas aprieta mientras se mueve
execute as @a[scores={sm.crouch=1..}] run function secret_milestones:milestone/movement/crouch
execute as @a[scores={sm.sprint=1..}] run function secret_milestones:milestone/movement/sprint
execute as @a[scores={sm.jump=1..}] run function secret_milestones:milestone/movement/jump

# Anzuelo del Abismo: el corcho se clava donde choca y al recoger el sedal el gancho empuja hacia ahí
execute as @a[gamemode=!spectator] if items entity @s weapon.mainhand minecraft:fishing_rod[minecraft:custom_data~{secret_milestones:"abyss_hook"}] at @s run function secret_milestones:item/abyss_hook/hold
execute as @a[gamemode=!spectator] unless items entity @s weapon.mainhand minecraft:fishing_rod if items entity @s weapon.offhand minecraft:fishing_rod[minecraft:custom_data~{secret_milestones:"abyss_hook"}] at @s run function secret_milestones:item/abyss_hook/hold
execute as @e[type=minecraft:marker,tag=sm.ga] at @s run function secret_milestones:item/abyss_hook/anchor
# Si el encantamiento no llegó a dar el empuje (cambió de ítem), se borra igual
execute as @a[scores={sm.gp=1}] run function secret_milestones:gen/grapple_clear
scoreboard players remove @a[scores={sm.gp=2..}] sm.gp 1

# Return by Death: soltarlo (Q) lo devuelve y lleva a donde murió; lo que soltó al morir vuelve al reaparecer
# (@e salta a los muertos). Las muertes van por advancement/death.
execute as @a[scores={sm.rzq=1..}] at @s run function secret_milestones:item/return_by_death/drop
execute as @e[type=minecraft:player,scores={sm.rzback=1..}] run function secret_milestones:item/return_by_death/back

# Eternal Feast: al comerlo queda una copia en la mano; se vuelve a llenar antes de sumar lo comido
execute as @a if items entity @s weapon.* minecraft:rabbit_stew[minecraft:custom_data~{secret_milestones:"eternal_feast",refill:1b}] run function secret_milestones:gen/feast_refill
execute as @a[scores={sm.fsync=1..}] run function secret_milestones:item/eternal_feast/sync
# Fruta Interdimensional: igual, y al comerla viaja de dimensión (item/dimension_chorus): espera a que cargue el destino
execute as @a if items entity @s weapon.* minecraft:chorus_fruit[minecraft:custom_data~{secret_milestones:"dimension_chorus",refill:1b}] run function secret_milestones:gen/chorus_refill
execute as @a[scores={sm.csync=1..}] run function secret_milestones:item/dimension_chorus/sync
execute as @a[scores={sm.chw=1..}] run function secret_milestones:item/dimension_chorus/try
execute as @a[scores={sm.chfx=1..}] run function secret_milestones:item/dimension_chorus/arrive

# Los hitos se revisan una vez por segundo
scoreboard players add #t sm.calc 1
execute if score #t sm.calc matches 20.. run function secret_milestones:milestone/check_all

# Debris Finder (va después de la revisión: #t vale 0 una vez por segundo)
scoreboard players remove @a[scores={sm.held=1..}] sm.held 1
scoreboard players remove @a[scores={sm.radar=1..}] sm.radar 1
execute as @a[gamemode=!spectator] if items entity @s weapon.mainhand minecraft:netherite_pickaxe[minecraft:custom_data~{secret_milestones:"debris_finder"}] run function secret_milestones:item/debris_finder/hold
# Kars Totem: la mano se anota antes de que el juego revise los tótems (eso pasa después, al morir)
scoreboard players remove @a[scores={sm.koff=1..}] sm.koff 1
execute as @a store success score @s sm.khand if items entity @s weapon.mainhand minecraft:totem_of_undying[minecraft:custom_data~{secret_milestones:"kars_totem"}]
execute as @a[scores={sm.khand=0}] if items entity @s weapon.offhand minecraft:totem_of_undying[minecraft:custom_data~{secret_milestones:"kars_totem"}] run scoreboard players set @s sm.khand 2
execute as @a[gamemode=!spectator] if items entity @s weapon.offhand minecraft:totem_of_undying[minecraft:custom_data~{secret_milestones:"kars_totem"}] run function secret_milestones:item/kars_totem/hold
# RedKeyStone
scoreboard players remove @a[scores={sm.wcd=1..}] sm.wcd 1
# DeepMine Crown (igual que las Horizon Walkers)
scoreboard players remove @a[scores={sm.crown=1..}] sm.crown 1
execute as @a[gamemode=!spectator] if items entity @s armor.head minecraft:netherite_helmet[minecraft:custom_data~{secret_milestones:"deepmine_crown"}] run function secret_milestones:item/deepmine_crown/wear
# Woodozer: después de la tala, anota a qué tronco apunta cada uno para el tick siguiente
kill @e[type=minecraft:marker,tag=sm.aim]
execute as @a[gamemode=!spectator,gamemode=!creative] if items entity @s weapon.mainhand minecraft:netherite_axe[minecraft:custom_data~{secret_milestones:"woodozer"}] unless predicate secret_milestones:sneaking at @s anchored eyes positioned ^ ^ ^ run function secret_milestones:item/woodozer/aim
# Horizon Walkers (igual que el Debris Finder, pero puestas)
scoreboard players remove @a[scores={sm.worn=1..}] sm.worn 1
execute as @a[gamemode=!spectator] if items entity @s armor.feet minecraft:netherite_boots[minecraft:custom_data~{secret_milestones:"farlands_explorer"}] run function secret_milestones:item/farlands_explorer/wear
# Dash Shadow: si el encantamiento no llegó a usar la dirección (se los quitó), se borra igual
scoreboard players remove @a[scores={sm.dgt=1..}] sm.dgt 1
scoreboard players set @a[scores={sm.dgt=0,sm.dgo=1..}] sm.dgo 0
# Thorfinn Harvest: el boomerang vuela, corta la cadena y vuelve (el lanzamiento va por advancement/thorfinn_use)
execute as @e[type=minecraft:item_display,tag=sm.hb] at @s run function secret_milestones:item/thorfinn/fly
# Hito 4: solo corre para quien abrió una bóveda en este tick
execute as @a[scores={sm.vk.n=1..}] run function secret_milestones:milestone/vault_open/used {k:"n"}
execute as @a[scores={sm.vk.o=1..}] run function secret_milestones:milestone/vault_open/used {k:"o"}
# Hito 16: solo corre para quien tradeó o mató aldeanos en este tick
execute as @a[scores={sm.vt.t=1..}] run function secret_milestones:milestone/villager_deal/used {k:"t"}
execute as @a[scores={sm.vt.k=1..}] run function secret_milestones:milestone/villager_deal/used {k:"k"}
# Control Gem: al soltarla vuelve y repone el stock; en la mano da Héroe de la aldea
execute as @e[type=minecraft:player,scores={sm.cgq=1..}] at @s run function secret_milestones:item/control_gem/drop
execute as @a[gamemode=!spectator] if items entity @s weapon.* minecraft:emerald[minecraft:custom_data~{secret_milestones:"control_gem"}] run function secret_milestones:item/control_gem/hold
scoreboard players remove @a[scores={sm.cgheld=1..}] sm.cgheld 1
execute as @e[type=minecraft:marker,tag=sm.cgk] at @s run function secret_milestones:item/control_gem/clock
# Hito 24: botones del Relicario, y su clic derecho mantenido (baja a 0 al soltar)
execute as @a[scores={sm.relic=1..}] run function secret_milestones:item/relic/pick
scoreboard players remove @a[scores={sm.ruse=1..}] sm.ruse 1
# Objetos de hito: quien no obtuvo ese hito no los puede tener. Exentos: creativo, espectador y los OP
# (sm.op: lo pone /function secret_milestones:menu, que requiere OP, o /tag <jugador> add sm.op)
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,tag=!sm.op,tag=!sm.admin] run function secret_milestones:gen/guard
# sm.mkuse: 5 mientras mantiene el clic derecho con TheMasterKey; baja a 0 al soltar (una bóveda por clic)
scoreboard players remove @a[scores={sm.mkuse=1..}] sm.mkuse 1
# sm.huse: 2 mientras mantiene el clic derecho con la azada; baja a 0 al soltar (un lanzamiento por clic)
scoreboard players remove @a[scores={sm.huse=1..}] sm.huse 1
# Españita Chaos Trident: cada tridente nuevo se revisa una vez (lanzado normal sale con Propulsión; agachado vuela y puede invocar rayos).
# Los rayos van por enchantment/trident_chaos.json. Sin daño de caída hasta tocar el suelo (después de 10 ticks).
execute as @e[type=minecraft:trident,tag=!sm.tseen] run function secret_milestones:item/chaos_trident/thrown
scoreboard players remove @a[scores={sm.tcd=1..}] sm.tcd 1
scoreboard players remove @a[scores={sm.tfall=1..}] sm.tfall 1
execute as @a[scores={sm.tfall=1..90}] if predicate secret_milestones:on_ground run scoreboard players set @s sm.tfall 0
# Españita Chaos Sword (igual que el Debris Finder, con Fuerza II). El caos al golpear va por enchantment/chaos.json
scoreboard players remove @a[scores={sm.sheld=1..}] sm.sheld 1
execute as @a[gamemode=!spectator] if items entity @s weapon.mainhand minecraft:netherite_sword[minecraft:custom_data~{secret_milestones:"chaos_sword"}] run function secret_milestones:item/chaos_sword/hold
# Aegis Heart (igual que las Horizon Walkers, con Resistencia II)
scoreboard players remove @a[scores={sm.aworn=1..}] sm.aworn 1
execute as @a[gamemode=!spectator] if items entity @s armor.chest minecraft:netherite_chestplate[minecraft:custom_data~{secret_milestones:"aegis_heart"}] run function secret_milestones:item/aegis_heart/wear
# Dash Shadow en creativo no: ahí el doble espacio es para volar
execute as @a[gamemode=!spectator,gamemode=!creative] if items entity @s armor.legs minecraft:netherite_leggings[minecraft:custom_data~{secret_milestones:"dash_shadow"}] run function secret_milestones:item/dash_shadow/wear
execute as @a[gamemode=!spectator] if items entity @s armor.legs minecraft:netherite_leggings[minecraft:custom_data~{secret_milestones:"dash_shadow"}] run function secret_milestones:item/dash_shadow/asset
# Armadura: que la Protección contra explosiones no anule el empuje de las Wind Charge (item/wind_fix)
execute as @a[gamemode=!spectator] run function secret_milestones:item/wind_fix
# Efectos al usar las recompensas (ver item/*/awaken): cuenta atrás de 10 s desde la última vez que la tuvo
# puesta o en la mano. Mientras la tiene, wear/hold la vuelven a poner en 200.
scoreboard players remove @a[scores={sm.wf=1..}] sm.wf 1
scoreboard players remove @a[scores={sm.wa=1..}] sm.wa 1
scoreboard players remove @a[scores={sm.wc=1..}] sm.wc 1
scoreboard players remove @a[scores={sm.wd=1..}] sm.wd 1
scoreboard players remove @a[scores={sm.ws=1..}] sm.ws 1
scoreboard players remove @a[scores={sm.wg=1..}] sm.wg 1
scoreboard players remove @a[scores={sm.wdf=1..}] sm.wdf 1
# Españita Chaos Bow y Trident: estela mientras vuelan (cada flecha nueva se revisa una vez)
execute as @e[type=minecraft:arrow,tag=!sm.aseen] run function secret_milestones:item/chaos_bow/shot
execute as @e[type=minecraft:arrow,tag=sm.carrow] at @s run function secret_milestones:item/chaos_bow/trail
execute as @e[type=minecraft:trident,tag=sm.ctrail] at @s if predicate secret_milestones:moving run function secret_milestones:item/chaos_trident/trail
# Forge Pick: lo que sale fundido humea (sm.fpu cuenta bloques minados con cualquier pico de netherita)
scoreboard players remove @a[scores={sm.fpcd=1..}] sm.fpcd 1
execute as @a[scores={sm.fpu=1..}] at @s run function secret_milestones:item/forge_pick/mined
# TheMasterKey y Control Gem: avisan cuando termina la recarga (una vez por segundo)
execute if score #t sm.calc matches 0 store result score #now sm.calc run time query gametime
execute if score #t sm.calc matches 0 as @a[scores={sm.mkcd=1..}] if score @s sm.mkcd <= #now sm.calc run function secret_milestones:item/master_key/ready
execute if score #t sm.calc matches 0 as @a[scores={sm.cgcd=1..}] if score @s sm.cgcd <= #now sm.calc run function secret_milestones:item/control_gem/ready
# Mientras recargan se ven apagadas (cd:1b): las que sacó de un cofre durante la recarga se apagan, y las que
# quedaron apagadas sin recarga (guardadas, o después de /reload) se encienden. Una vez por segundo.
execute if score #t sm.calc matches 0 as @a[scores={sm.mkcd=1..}] run function secret_milestones:gen/cd/master_key_on
execute if score #t sm.calc matches 0 as @a[scores={sm.cgcd=1..}] run function secret_milestones:gen/cd/control_gem_on
execute if score #t sm.calc matches 0 as @a unless score @s sm.mkcd matches 1.. if items entity @s container.* minecraft:ominous_trial_key[minecraft:custom_data~{secret_milestones:"master_key",cd:1b}] run function secret_milestones:gen/cd/master_key_off
execute if score #t sm.calc matches 0 as @a unless score @s sm.mkcd matches 1.. if items entity @s weapon.offhand minecraft:ominous_trial_key[minecraft:custom_data~{secret_milestones:"master_key",cd:1b}] run function secret_milestones:gen/cd/master_key_off
execute if score #t sm.calc matches 0 as @a unless score @s sm.cgcd matches 1.. if items entity @s container.* minecraft:emerald[minecraft:custom_data~{secret_milestones:"control_gem",cd:1b}] run function secret_milestones:gen/cd/control_gem_off
execute if score #t sm.calc matches 0 as @a unless score @s sm.cgcd matches 1.. if items entity @s weapon.offhand minecraft:emerald[minecraft:custom_data~{secret_milestones:"control_gem",cd:1b}] run function secret_milestones:gen/cd/control_gem_off
# Las recompensas con el lore viejo (el que explicaba cómo se usan) pasan al nuevo
execute if score #t sm.calc matches 0 as @a run function secret_milestones:gen/relore
# Fruta Interdimensional: la recarga se mira cada tick (es corta). Las que quedaron recargando sin dueño en recarga
# (guardadas en un cofre, o después de /reload) se arreglan una vez por segundo.
execute as @a[scores={sm.chcd=1..}] run function secret_milestones:item/dimension_chorus/cooldown
execute if score #t sm.calc matches 0 as @a unless score @s sm.chcd matches 1.. if items entity @s container.* minecraft:chorus_fruit[minecraft:custom_data~{secret_milestones:"dimension_chorus",cd:1b}] run function secret_milestones:gen/chorus_ready
execute if score #t sm.calc matches 0 as @a unless score @s sm.chcd matches 1.. if items entity @s weapon.offhand minecraft:chorus_fruit[minecraft:custom_data~{secret_milestones:"dimension_chorus",cd:1b}] run function secret_milestones:gen/chorus_ready
scoreboard players remove @a[scores={sm.chuse=1..}] sm.chuse 1
# Ceremonia al completar un hito (ceremony/): 3 segundos, la ve y la oye solo quien lo completó
execute as @a[scores={sm.cer=1..}] at @s run function secret_milestones:ceremony/tick
