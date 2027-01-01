# Desinstalar: /function secret_milestones:uninstall y después quitar el datapack.
# No borra claimed, players, stone, zones, bow, deaths, loot, vaults, villagers, relic, ores, ore_marks, ore_orphans, debris*, fishing, farlands, redstone, life, logs, log_zones, deep, deep_zones, soils, soil_zones, moves, jump_zones, hurt, hurt_zones, harvest, fruit_marks, feast, explore ni link (qué estadísticas activó el admin): sin esos registros, al reinstalar se
# repetirían premios, se perdería el progreso y se vaciarían los cupos de los generadores.
scoreboard objectives remove sm.calc
scoreboard objectives remove sm.leave
scoreboard objectives remove sm.admin
scoreboard objectives remove sm.time
scoreboard objectives remove sm.id
scoreboard objectives remove sm.named
scoreboard objectives remove sm.mined
scoreboard objectives remove sm.placed
scoreboard objectives remove sm.valid
function secret_milestones:gen/stone_uninstall
scoreboard objectives remove sm.old
data remove storage secret_milestones:tmp old
scoreboard objectives remove sm.bow
scoreboard objectives remove sm.death
tag @a remove sm.lootok
scoreboard objectives remove sm.loot
scoreboard objectives remove sm.vk.n
scoreboard objectives remove sm.vk.o
scoreboard objectives remove sm.vn
scoreboard objectives remove sm.vo
scoreboard objectives remove sm.mkcd
scoreboard objectives remove sm.relic
scoreboard objectives remove sm.ruse
data remove storage secret_milestones:tmp g
data remove storage secret_milestones:tmp rp
scoreboard objectives remove sm.vt.t
scoreboard objectives remove sm.vt.k
scoreboard objectives remove sm.vgt
scoreboard objectives remove sm.vgc
scoreboard objectives remove sm.vgk
scoreboard objectives remove sm.cgq
scoreboard objectives remove sm.cgcd
scoreboard objectives remove sm.cgheld
scoreboard objectives remove sm.cgt
scoreboard objectives remove sm.gp
function secret_milestones:gen/grapple_uninstall
kill @e[type=minecraft:marker,tag=sm.ga]
kill @e[type=minecraft:marker,tag=sm.cgk]
scoreboard objectives remove sm.mkuse
data remove storage secret_milestones:tmp mk
scoreboard objectives remove sm.rzq
scoreboard objectives remove sm.rzarm
scoreboard objectives remove sm.rzback
tag @a remove sm.rzme
data remove storage secret_milestones:tmp death
data remove storage secret_milestones:tmp rz
scoreboard objectives remove sm.dmined
scoreboard objectives remove sm.debris
scoreboard objectives remove sm.fish
scoreboard objectives remove sm.held
scoreboard objectives remove sm.radar
scoreboard objectives remove sm.far
scoreboard objectives remove sm.worn
scoreboard objectives remove sm.red
scoreboard objectives remove sm.wrench
scoreboard objectives remove sm.wcd
scoreboard objectives remove sm.life
scoreboard objectives remove sm.died
scoreboard objectives remove sm.afk
scoreboard objectives remove sm.yaw
scoreboard objectives remove sm.pitch
scoreboard objectives remove sm.khand
scoreboard objectives remove sm.koff
function secret_milestones:gen/red_uninstall
function secret_milestones:gen/log_uninstall
function secret_milestones:gen/deep_uninstall
function secret_milestones:gen/ore_uninstall
scoreboard objectives remove sm.ore
data remove storage secret_milestones:tmp ore
function secret_milestones:gen/soil_uninstall
scoreboard objectives remove sm.smined
scoreboard objectives remove sm.soil
scoreboard objectives remove sm.deep
scoreboard objectives remove sm.crown
scoreboard objectives remove sm.lmined
scoreboard objectives remove sm.lkind
scoreboard objectives remove sm.log
scoreboard objectives remove sm.crouch
scoreboard objectives remove sm.sprint
scoreboard objectives remove sm.jump
scoreboard objectives remove sm.mc
scoreboard objectives remove sm.ms
scoreboard objectives remove sm.mj
scoreboard objectives remove sm.dcd
scoreboard objectives remove sm.jprev
scoreboard objectives remove sm.dtap
scoreboard objectives remove sm.dair
scoreboard objectives remove sm.dgo
scoreboard objectives remove sm.dpb
scoreboard objectives remove sm.dgt
tag @a remove sm.msave
scoreboard objectives remove sm.hmel
scoreboard objectives remove sm.hpro
scoreboard objectives remove sm.hexp
scoreboard objectives remove sm.hfir
scoreboard objectives remove sm.hbos
scoreboard objectives remove sm.aworn
scoreboard objectives remove sm.sheld
scoreboard objectives remove sm.chaos
scoreboard objectives remove sm.combo
scoreboard objectives remove sm.clast
scoreboard objectives remove sm.mchaos
scoreboard objectives remove sm.tchaos
scoreboard objectives remove sm.tproc
scoreboard objectives remove sm.tgo
scoreboard objectives remove sm.tfall
scoreboard objectives remove sm.tcd
scoreboard objectives remove sm.fsync
scoreboard objectives remove sm.exp
function secret_milestones:item/dimension_chorus/cleanup
scoreboard objectives remove sm.chw
scoreboard objectives remove sm.chcd
scoreboard objectives remove sm.chfx
scoreboard objectives remove sm.csync
scoreboard objectives remove sm.chuse
data remove storage secret_milestones:chorus wait
data remove storage secret_milestones:tmp ex
data remove storage secret_milestones:tmp ch
function secret_milestones:gen/feast_uninstall
scoreboard objectives remove sm.food
kill @e[type=minecraft:marker,tag=sm.mimp]
kill @e[type=minecraft:marker,tag=sm.mdir]
function secret_milestones:gen/harvest_uninstall
scoreboard objectives remove sm.harv
scoreboard objectives remove sm.hg
scoreboard objectives remove sm.hbs
scoreboard objectives remove sm.hage
scoreboard objectives remove sm.huse
kill @e[type=minecraft:item_display,tag=sm.hb]
kill @e[type=minecraft:marker,tag=sm.hx]
kill @e[type=minecraft:marker,tag=sm.ht]
tag @e[type=minecraft:item,tag=sm.hl] remove sm.hl
data remove storage secret_milestones:tmp th
data remove storage secret_milestones:tmp hv
data remove storage secret_milestones:tmp fr
kill @e[type=minecraft:marker,tag=sm.aim]
tag @a remove sm.admin
tag @a remove sm.op
data remove storage secret_milestones:tmp who
data remove storage secret_milestones:tmp ui
data remove storage secret_milestones:tmp reg
data remove storage secret_milestones:tmp zone
data remove storage secret_milestones:tmp pos
data remove storage secret_milestones:tmp place
data remove storage secret_milestones:tmp queue
data remove storage secret_milestones:db stats
data remove storage secret_milestones:link statscraft
data remove storage secret_milestones:tmp lq
data remove storage secret_milestones:tmp lm
data remove storage secret_milestones:tmp lp
data remove storage secret_milestones:tmp lr
data remove storage secret_milestones:tmp lu
data remove storage secret_milestones:tmp la
data remove storage secret_milestones:tmp lk
data remove storage secret_milestones:tmp row
data remove storage secret_milestones:tmp kill
data remove storage secret_milestones:tmp status
data remove storage secret_milestones:tmp sel
data remove storage secret_milestones:tmp m
data remove storage secret_milestones:tmp h
data remove storage secret_milestones:tmp b
data remove storage secret_milestones:tmp line
data remove storage secret_milestones:tmp at
data remove storage secret_milestones:tmp pl
data remove storage secret_milestones:tmp near
data remove storage secret_milestones:tmp marks
data remove storage secret_milestones:tmp be
data remove storage secret_milestones:tmp deep
data remove storage secret_milestones:db milestones
scoreboard objectives remove sm.wf
scoreboard objectives remove sm.wa
scoreboard objectives remove sm.wc
scoreboard objectives remove sm.wd
scoreboard objectives remove sm.ws
scoreboard objectives remove sm.wg
scoreboard objectives remove sm.wdf
scoreboard objectives remove sm.fpu
scoreboard objectives remove sm.fpcd
scoreboard objectives remove sm.cer
data remove storage secret_milestones:cer list
tag @e[type=minecraft:arrow] remove sm.aseen
tag @e[type=minecraft:arrow] remove sm.carrow
tag @e[type=minecraft:trident] remove sm.ctrail
tag @a remove sm.kfx
tag @a remove sm.abme
tag @a remove sm.rvme
data remove storage secret_milestones:tmp rv
tellraw @s {text:"Secret-Milestones desinstalado. Ahora quita el datapack de la carpeta datapacks y usa /reload.",color:"green"}
