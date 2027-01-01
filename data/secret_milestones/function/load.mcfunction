# Secret-Milestones - carga
scoreboard objectives add sm.calc dummy
# Detecta cuando un jugador vuelve a entrar
scoreboard objectives add sm.leave minecraft.custom:minecraft.leave_game
# Botones del panel de admin (solo funciona para quien abrió /function secret_milestones:menu)
scoreboard objectives add sm.admin trigger
# Ticks que le quedan al permiso del panel
scoreboard objectives add sm.time dummy
# Al arrancar o recargar se cierran todos los permisos, también los de desconectados
# (un cierre forzado no suma leave_game y el permiso quedaría guardado)
scoreboard players reset * sm.admin
scoreboard players reset * sm.time
# Panel: hitos que muestra, cuántos por página y constantes para los valores de los botones
function secret_milestones:milestone/registry
# Hitos por página del panel: todos en una pantalla, a dos columnas (si algún día son más, pagina sola)
scoreboard players set #page sm.calc 24
scoreboard players set #10 sm.calc 10
scoreboard players set #100000 sm.calc 100000
# Id numérico de cada jugador (sale de su UUID) y si ya se guardó su nombre
scoreboard objectives add sm.id dummy
scoreboard objectives add sm.named dummy
# Hito 10: lo minado y colocado desde el último tick, y el progreso válido
scoreboard objectives add sm.mined minecraft.mined:minecraft.stone
scoreboard objectives add sm.placed minecraft.used:minecraft.stone
scoreboard objectives add sm.valid dummy
# Las demás piedras que cuentan (granito, tuff, netherrack...; lista en tools/generate.py), y si al jugador ya se le
# sumó lo que minó de ellas antes de que contaran (0 falta, 1 ya)
function secret_milestones:gen/stone_load
scoreboard objectives add sm.old dummy
# Hito 3: formas de morir que lleva cada jugador, sin contar el hambre (solo se pide en Difícil), y las metas
scoreboard objectives add sm.death dummy
function secret_milestones:gen/death_goal
# Return by Death: soltó una brújula de recuperación, el próximo uso lo lleva a donde murió
# (1 sí, 0 ya lo usó, 2 murió en el vacío) y cuántos hay que devolverle al reaparecer
scoreboard objectives add sm.rzq minecraft.dropped:minecraft.recovery_compass
scoreboard objectives add sm.rzarm dummy
scoreboard objectives add sm.rzback dummy
# Hito 1: cofres de botín abiertos que nadie había abierto
scoreboard objectives add sm.loot dummy
# Hito 4: bóvedas abiertas con cada llave desde el último tick (solo sube si la bóveda la aceptó), y lo guardado
scoreboard objectives add sm.vk.n minecraft.used:minecraft.trial_key
scoreboard objectives add sm.vk.o minecraft.used:minecraft.ominous_trial_key
scoreboard objectives add sm.vn dummy
scoreboard objectives add sm.vo dummy
# Hito 16: trades y aldeanos matados desde el último tick, y lo guardado (trades, curas, matados)
scoreboard objectives add sm.vt.t minecraft.custom:minecraft.traded_with_villager
scoreboard objectives add sm.vt.k minecraft.killed:minecraft.villager
scoreboard objectives add sm.vgt dummy
scoreboard objectives add sm.vgc dummy
scoreboard objectives add sm.vgk dummy
# Control Gem: esmeraldas soltadas, tick del mundo en que se recarga, y si la tenía en la mano (como sm.held)
scoreboard objectives add sm.cgq minecraft.dropped:minecraft.emerald
scoreboard objectives add sm.cgcd dummy
scoreboard objectives add sm.cgheld dummy
# Control Gem: ticks del reloj que dibuja al reponer (item/control_gem/clock)
scoreboard objectives add sm.cgt dummy
scoreboard players set #12 sm.calc 12
scoreboard players set #180 sm.calc 180
# Anzuelo del Abismo: el empuje pendiente del gancho (ticks que le quedan) y sus bits (gen/grapple_load)
scoreboard objectives remove sm.gu
scoreboard objectives add sm.gp dummy
function secret_milestones:gen/grapple_load
scoreboard players set #11 sm.calc 11
scoreboard players set #100 sm.calc 100
scoreboard players set #1000 sm.calc 1000
# Hito 24: meta (gen/platinum_load), botones del Relicario y su clic derecho mantenido (como sm.huse)
function secret_milestones:gen/platinum_load
scoreboard objectives add sm.relic trigger
scoreboard objectives add sm.ruse dummy
# TheMasterKey: tick del mundo en que se recarga, y el clic derecho mantenido (como sm.huse)
scoreboard objectives add sm.mkcd dummy
scoreboard objectives add sm.mkuse dummy
# Hito 5: tipos de mob matados con arco. La meta cambia con la versión del juego.
scoreboard objectives add sm.bow dummy
function secret_milestones:gen/bow_goal
# Hito 11: debris minado desde el último tick y progreso válido.
# Meta: 164 bloques de netherita x 9 lingotes x 4 de debris = 5904.
scoreboard objectives add sm.dmined minecraft.mined:minecraft.ancient_debris
scoreboard objectives add sm.debris dummy
scoreboard players set #16 sm.calc 16
# Cuánto debris le cuenta a cada jugador cada zona (medido: desde una se alcanzan 12 como mucho)
scoreboard players set #debris_cap sm.calc 16
# Debris Finder: lo tenía en la mano el tick anterior, y espera del radar
scoreboard objectives add sm.held dummy
scoreboard objectives add sm.radar dummy
# Hito 2: tesoros pescados en aguas abiertas
scoreboard objectives add sm.fish dummy
# Hito 7: lo más lejos que llegó cada jugador del centro (X o Z), y la meta.
# Un millón: por el Nether son 125000, unos 4 GB de terreno a 32 chunks (el borde del mundo serían unos 110 GB).
scoreboard objectives add sm.far dummy
scoreboard players set #farlands sm.calc 1000000
# Horizon Walkers: las tenía puestas el tick anterior
scoreboard objectives add sm.worn dummy
# Hito 9: lo crafteado de cada componente desde el último segundo, y cuántos llegaron a 1000
function secret_milestones:gen/red_load
scoreboard objectives add sm.red dummy
# RedKeyStone: espera entre giros (el clic derecho va por advancement/red_power_use). sm.wrench era el de la
# caña con zanahoria de antes: ya no se usa
scoreboard objectives remove sm.wrench
scoreboard objectives add sm.wcd dummy
# Hito 22: ticks vivo desde la última muerte (solo conectado), y muertes desde el último segundo.
# Meta: 1000 días de 24000 ticks.
scoreboard objectives add sm.life dummy
scoreboard objectives add sm.died deathCount
scoreboard players set #life_goal sm.calc 24000000
scoreboard players set #24000 sm.calc 24000
# Anti-AFK: segundos sin girar la cámara (y la última cámara vista) antes de que deje de sumar
scoreboard objectives add sm.afk dummy
scoreboard objectives add sm.yaw dummy
scoreboard objectives add sm.pitch dummy
scoreboard players set #afk_limit sm.calc 120
# Kars Totem: en qué mano está (1 principal, 2 segunda) y si estaba en la segunda el tick anterior
scoreboard objectives add sm.khand dummy
scoreboard objectives add sm.koff dummy
# Hito 8: troncos talados y colocados de cada tipo, el total del tick, de qué tipo era y el progreso válido
function secret_milestones:gen/log_load
scoreboard objectives add sm.lmined dummy
scoreboard objectives add sm.lkind dummy
scoreboard objectives add sm.log dummy
# Cuántos troncos le cuenta a cada jugador cada zona de 16x16x16, y cuántos tala el Woodozer de una vez
scoreboard players set #log_cap sm.calc 1000
scoreboard players set #fell_cap sm.calc 256
# Hito 19: lo minado y colocado de cada bloque, cuántos llegaron a su meta, y el cupo por zona
# de los que se pueden poner y romper (natural: el deepslate llena la zona, una mancha de tuff tiene ~600)
function secret_milestones:gen/deep_load
scoreboard objectives add sm.deep dummy
scoreboard players set #cap_deepslate sm.calc 5500
scoreboard players set #cap_tuff sm.calc 2000
# Hito 18: lo minado de cada mena de piedra y cuántas llegaron a su meta (metas en tools/generate.py)
function secret_milestones:gen/ore_load
scoreboard objectives add sm.ore dummy
# DeepMine Crown: la tenía puesta el tick anterior
scoreboard objectives add sm.crown dummy
# Hito 6: bloques blandos excavados y colocados de cada tipo, el total del tick y el progreso válido
function secret_milestones:gen/soil_load
scoreboard objectives add sm.smined dummy
scoreboard objectives add sm.soil dummy
# Cuántos bloques blandos le cuenta a cada jugador cada zona de 16x16x16
scoreboard players set #soil_cap sm.calc 2000
# Hito 14: lo movido agachado y corriendo (cm) y los saltos desde el último tick, y el progreso válido.
# Metas: 300 km agachado, 1000 km corriendo y 100.000 saltos (en milestone/check_all).
scoreboard objectives add sm.crouch minecraft.custom:minecraft.crouch_one_cm
scoreboard objectives add sm.sprint minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add sm.jump minecraft.custom:minecraft.jump
scoreboard objectives add sm.mc dummy
scoreboard objectives add sm.ms dummy
scoreboard objectives add sm.mj dummy
# Cuántos saltos le cuenta a cada jugador cada zona de 16x16x16
scoreboard players set #jump_cap sm.calc 500
# Dash Shadow: espera entre dashes, ventana del doble espacio (ticks), y el estado de cada jugador:
# espacio el tick anterior, ventana abierta, ya dasheó en este salto, dirección, tramo de cámara y su vida
scoreboard players set #dash_cd sm.calc 30
scoreboard players set #dash_window sm.calc 7
scoreboard players set #3 sm.calc 3
scoreboard objectives add sm.dcd dummy
scoreboard objectives add sm.jprev dummy
scoreboard objectives add sm.dtap dummy
scoreboard objectives add sm.dair dummy
scoreboard objectives add sm.dgo dummy
scoreboard objectives add sm.dpb dummy
scoreboard objectives add sm.dgt dummy
# Hito 17: daño recibido antes de la armadura, en décimas de vida (1 corazón = 20), de cada tipo:
# golpes, proyectiles, explosiones, fuego y lava, y jefes. Metas en milestone/check_all.
scoreboard objectives add sm.hmel dummy
scoreboard objectives add sm.hpro dummy
scoreboard objectives add sm.hexp dummy
scoreboard objectives add sm.hfir dummy
scoreboard objectives add sm.hbos dummy
scoreboard players set #20 sm.calc 20
scoreboard players set #60 sm.calc 60
# Cuánto daño le cuenta a cada jugador cada zona de 16x16x16 (en décimas: 5000 = 250 corazones; 0 = sin cupo)
scoreboard players set #hcap_mel sm.calc 5000
scoreboard players set #hcap_pro sm.calc 5000
scoreboard players set #hcap_exp sm.calc 5000
scoreboard players set #hcap_fir sm.calc 1000
scoreboard players set #hcap_bos sm.calc 0
# Aegis Heart: la tenía puesta el tick anterior
scoreboard objectives add sm.aworn dummy
# Hito 20: Españita Chaos Sword. La tenía en la mano el tick anterior, y su probabilidad de caos en milésimas:
# empieza en #chaos_base, sube #chaos_step por cada golpe sin suerte hasta #chaos_max, y al salir vuelve a empezar.
# En promedio sale cada unos 12 golpes.
# Combo (item/chaos_sword/combo): sm.combo = golpes seguidos acertados, sm.clast = cuándo sumó el último (gametime).
# #combo_gap: ticks mínimos entre golpes para que sumen (la espada carga en 12,5); #combo_window: ticks sin acertar
# hasta que el combo se pierde.
scoreboard objectives add sm.sheld dummy
scoreboard objectives add sm.chaos dummy
scoreboard objectives add sm.combo dummy
scoreboard objectives add sm.clast dummy
scoreboard players set #chaos_base sm.calc 10
scoreboard players set #chaos_step sm.calc 10
scoreboard players set #chaos_max sm.calc 200
scoreboard players set #combo_gap sm.calc 10
scoreboard players set #combo_window sm.calc 50
# #combo_bonus: probabilidad de caos extra (milésimas) por cada tramo del combo (hasta +15% en el Nv. MAX)
scoreboard players set #combo_bonus sm.calc 50
# Hito 12: lo cosechado de cada cultivo desde el último tick, y cuántos llegaron a su meta (metas en tools/generate.py)
function secret_milestones:gen/harvest_load
scoreboard objectives add sm.harv dummy
scoreboard players set #2 sm.calc 2
scoreboard players set #-1 sm.calc -1
# Thorfinn Harvest: hasta cuántos bloques del cultivo clicado llega la cadena, y el estado de cada
# boomerang (ola de cada marker, ida o vuelta, ticks en el aire)
scoreboard players set #harvest_reach sm.calc 64
scoreboard objectives add sm.hg dummy
scoreboard objectives add sm.hbs dummy
scoreboard objectives add sm.hage dummy
scoreboard objectives add sm.huse dummy
# Hito 13: Españita Chaos Mace. Probabilidad de caos de cada golpe pesado, en milésimas (como la espada, más alta
# porque los golpes pesados son pocos): empieza en #mchaos_base, sube #mchaos_step por golpe sin suerte hasta #mchaos_max.
# En promedio sale cada unos 10 golpes pesados. #mchaos_lift: fuerza hacia arriba con la que salen los mobs (milésimas).
scoreboard objectives add sm.mchaos dummy
scoreboard players set #mchaos_base sm.calc 15
scoreboard players set #mchaos_step sm.calc 15
scoreboard players set #mchaos_max sm.calc 250
scoreboard players set #mchaos_lift sm.calc 1100
# Hito 15: lo comido de cada comida desde el último segundo, y cuántas llegaron a 500 (lista en tools/generate.py)
function secret_milestones:gen/feast_load
scoreboard objectives add sm.food dummy
# Eternal Feast: probabilidad de la bendición (un efecto bueno fuerte por 1 minuto) cada vez que se come, en milésimas
scoreboard players set #feast_boost sm.calc 20
# sm.fsync: ticks que faltan para volver a mandarle el Eternal Feast al cliente (item/eternal_feast/sync)
scoreboard objectives add sm.fsync dummy
# Hito 21: biomas y estructuras que lleva cada jugador (de las tres dimensiones), y la meta
scoreboard objectives add sm.exp dummy
function secret_milestones:gen/explore_goal
# Fruta Interdimensional: ticks que le quedan al viaje pendiente (esperando que cargue el destino), tick del mundo en
# que termina la recarga (0 = lista), efectos de llegada (ticks) y el arreglo visual del cliente (como sm.fsync).
# Los viajes que quedaron a medias se cancelan y se liberan sus chunks.
scoreboard objectives add sm.chw dummy
scoreboard objectives add sm.chcd dummy
scoreboard objectives add sm.chfx dummy
scoreboard objectives add sm.csync dummy
# sm.chuse: 5 mientras mantiene el clic derecho con la fruta recargando (como sm.mkuse). Duración de la recarga
scoreboard objectives add sm.chuse dummy
function secret_milestones:gen/chorus_load
function secret_milestones:item/dimension_chorus/cleanup
scoreboard players reset * sm.chw
# Hito 23: Españita Chaos Trident. Probabilidad de caos de cada impacto del tridente lanzado, en milésimas (como el mazo):
# empieza en #tchaos_base, sube #tchaos_step por impacto sin suerte hasta #tchaos_max. sm.tproc: el rayo va a salir.
# Propulsión (lanzarlo sin agacharse): sm.tgo = empujar este tick, sm.tfall = sin daño de caída (ticks),
# sm.tcd = espera hasta la siguiente (#tide_cd, en ticks; 0 = sin espera, se puede spamear como la vanilla).
scoreboard objectives add sm.tchaos dummy
scoreboard objectives add sm.tproc dummy
scoreboard objectives add sm.tgo dummy
scoreboard objectives add sm.tfall dummy
scoreboard objectives add sm.tcd dummy
scoreboard players set #tchaos_base sm.calc 20
scoreboard players set #tchaos_step sm.calc 20
scoreboard players set #tchaos_max sm.calc 300
scoreboard players set #tide_cd sm.calc 0
scoreboard players set @a sm.tproc 0
scoreboard players set @a sm.tgo 0
scoreboard players set @a sm.tcd 0
# Cuánta piedra (stone y las demás, juntas) le cuenta a cada jugador cada zona de 16x16x16
scoreboard players set #cap sm.calc 5500
execute unless data storage secret_milestones:players list run data modify storage secret_milestones:players list set value []
# Una sola vez: devuelve lo que la versión anterior restó por colocar
execute unless data storage secret_milestones:db {refunded:1b} run function secret_milestones:milestone/stone_1m/refund

# Efectos al usar las recompensas. "Despertar": un efecto corto al ponerse o sacar una recompensa que no tenía
# puesta o en la mano desde hace 10 s (cuenta atrás en ticks: armaduras sm.wf/wa/wc/wd, en la mano sm.ws/wg/wdf).
scoreboard objectives add sm.wf dummy
scoreboard objectives add sm.wa dummy
scoreboard objectives add sm.wc dummy
scoreboard objectives add sm.wd dummy
scoreboard objectives add sm.ws dummy
scoreboard objectives add sm.wg dummy
scoreboard objectives add sm.wdf dummy
# Forge Pick: bloques minados con un pico de netherita en este tick, y la espera del siseo (que no suene en cada bloque)
scoreboard objectives add sm.fpu minecraft.used:minecraft.netherite_pickaxe
scoreboard objectives add sm.fpcd dummy
scoreboard players set #4 sm.calc 4
# Ceremonia al completar un hito: en qué tick va (0 = ninguna). El tema de cada una, en storage secret_milestones:cer
scoreboard objectives add sm.cer dummy
execute unless data storage secret_milestones:cer list run data modify storage secret_milestones:cer list set value []

# Quién obtuvo cada hito, por UUID (así no se repite al cambiar de nick)
execute unless data storage secret_milestones:claimed stone_1m run data modify storage secret_milestones:claimed stone_1m set value []
execute unless data storage secret_milestones:claimed death_all run data modify storage secret_milestones:claimed death_all set value []
execute unless data storage secret_milestones:claimed loot_500 run data modify storage secret_milestones:claimed loot_500 set value []
execute unless data storage secret_milestones:claimed vault_open run data modify storage secret_milestones:claimed vault_open set value []
execute unless data storage secret_milestones:claimed villager_deal run data modify storage secret_milestones:claimed villager_deal set value []
execute unless data storage secret_milestones:claimed bow_all run data modify storage secret_milestones:claimed bow_all set value []
execute unless data storage secret_milestones:claimed debris_beacon run data modify storage secret_milestones:claimed debris_beacon set value []
execute unless data storage secret_milestones:claimed treasure_500 run data modify storage secret_milestones:claimed treasure_500 set value []
execute unless data storage secret_milestones:claimed farlands run data modify storage secret_milestones:claimed farlands set value []
execute unless data storage secret_milestones:claimed redstone_1000 run data modify storage secret_milestones:claimed redstone_1000 set value []
execute unless data storage secret_milestones:claimed life_1000 run data modify storage secret_milestones:claimed life_1000 set value []
execute unless data storage secret_milestones:claimed log_100k run data modify storage secret_milestones:claimed log_100k set value []
execute unless data storage secret_milestones:claimed ore_mine run data modify storage secret_milestones:claimed ore_mine set value []
execute unless data storage secret_milestones:claimed deep_mine run data modify storage secret_milestones:claimed deep_mine set value []
execute unless data storage secret_milestones:claimed soil_250k run data modify storage secret_milestones:claimed soil_250k set value []
execute unless data storage secret_milestones:claimed movement run data modify storage secret_milestones:claimed movement set value []
execute unless data storage secret_milestones:claimed hurt run data modify storage secret_milestones:claimed hurt set value []
execute unless data storage secret_milestones:claimed armor_set run data modify storage secret_milestones:claimed armor_set set value []
execute unless data storage secret_milestones:claimed harvest run data modify storage secret_milestones:claimed harvest set value []
execute unless data storage secret_milestones:claimed tool_set run data modify storage secret_milestones:claimed tool_set set value []
execute unless data storage secret_milestones:claimed feast_500 run data modify storage secret_milestones:claimed feast_500 set value []
execute unless data storage secret_milestones:claimed weapon_set run data modify storage secret_milestones:claimed weapon_set set value []
execute unless data storage secret_milestones:claimed explore_all run data modify storage secret_milestones:claimed explore_all set value []
execute unless data storage secret_milestones:claimed platinum run data modify storage secret_milestones:claimed platinum set value []

# Estadísticas para StatsCraft (si está instalado): qué muestra cada hito, y cuáles activó el admin
# (on.<id> = 1b). Va después de gen/bow_goal porque usa su meta.
function secret_milestones:gen/stats
execute unless data storage secret_milestones:link on run data modify storage secret_milestones:link on set value {}
execute as @a run function secret_milestones:player/login
