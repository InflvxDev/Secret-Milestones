# GENERADO por tools/generate.py: no editar a mano
# Interno: {id}. Formas de morir que le faltan al jugador -> tmp lx
execute store result score #diff sm.calc run difficulty
$execute unless data storage secret_milestones:deaths p$(id).arrow run data modify storage secret_milestones:tmp lx append value {text:"Flecha"}
$execute unless data storage secret_milestones:deaths p$(id).bad_respawn_point run data modify storage secret_milestones:tmp lx append value {text:"Cama en el Nether o el End"}
$execute unless data storage secret_milestones:deaths p$(id).cactus run data modify storage secret_milestones:tmp lx append value {text:"Cactus"}
$execute unless data storage secret_milestones:deaths p$(id).campfire run data modify storage secret_milestones:tmp lx append value {text:"Fogata"}
$execute unless data storage secret_milestones:deaths p$(id).cramming run data modify storage secret_milestones:tmp lx append value {text:"Aplastado por entidades"}
$execute unless data storage secret_milestones:deaths p$(id).drown run data modify storage secret_milestones:tmp lx append value {text:"Ahogado"}
$execute unless data storage secret_milestones:deaths p$(id).ender_pearl run data modify storage secret_milestones:tmp lx append value {text:"Perla de ender"}
$execute unless data storage secret_milestones:deaths p$(id).explosion run data modify storage secret_milestones:tmp lx append value {text:"Explosión ajena"}
$execute unless data storage secret_milestones:deaths p$(id).fall run data modify storage secret_milestones:tmp lx append value {text:"Caída"}
$execute unless data storage secret_milestones:deaths p$(id).falling_anvil run data modify storage secret_milestones:tmp lx append value {text:"Yunque"}
$execute unless data storage secret_milestones:deaths p$(id).falling_stalactite run data modify storage secret_milestones:tmp lx append value {text:"Estalactita"}
$execute unless data storage secret_milestones:deaths p$(id).fireball run data modify storage secret_milestones:tmp lx append value {text:"Bola de fuego de un mob"}
$execute unless data storage secret_milestones:deaths p$(id).fireworks run data modify storage secret_milestones:tmp lx append value {text:"Cohete"}
$execute unless data storage secret_milestones:deaths p$(id).fly_into_wall run data modify storage secret_milestones:tmp lx append value {text:"Chocar con élitros"}
$execute unless data storage secret_milestones:deaths p$(id).freeze run data modify storage secret_milestones:tmp lx append value {text:"Congelado"}
$execute unless data storage secret_milestones:deaths p$(id).hot_floor run data modify storage secret_milestones:tmp lx append value {text:"Bloque de magma"}
$execute unless data storage secret_milestones:deaths p$(id).in_fire run data modify storage secret_milestones:tmp lx append value {text:"Fuego"}
$execute unless data storage secret_milestones:deaths p$(id).in_wall run data modify storage secret_milestones:tmp lx append value {text:"Asfixia en un bloque"}
$execute unless data storage secret_milestones:deaths p$(id).indirect_magic run data modify storage secret_milestones:tmp lx append value {text:"Magia de un mob o poción"}
$execute unless data storage secret_milestones:deaths p$(id).lava run data modify storage secret_milestones:tmp lx append value {text:"Lava"}
$execute unless data storage secret_milestones:deaths p$(id).lightning_bolt run data modify storage secret_milestones:tmp lx append value {text:"Rayo"}
$execute unless data storage secret_milestones:deaths p$(id).magic run data modify storage secret_milestones:tmp lx append value {text:"Flecha de daño de dispensador"}
$execute unless data storage secret_milestones:deaths p$(id).mob_attack run data modify storage secret_milestones:tmp lx append value {text:"Golpe de un mob"}
$execute unless data storage secret_milestones:deaths p$(id).mob_attack_no_aggro run data modify storage secret_milestones:tmp lx append value {text:"Embestida de cabra"}
$execute unless data storage secret_milestones:deaths p$(id).mob_projectile run data modify storage secret_milestones:tmp lx append value {text:"Bala de shulker"}
$execute unless data storage secret_milestones:deaths p$(id).on_fire run data modify storage secret_milestones:tmp lx append value {text:"Quemado"}
$execute unless data storage secret_milestones:deaths p$(id).out_of_world run data modify storage secret_milestones:tmp lx append value {text:"Vacío"}
$execute unless data storage secret_milestones:deaths p$(id).player_explosion run data modify storage secret_milestones:tmp lx append value {text:"Explosión propia"}
$execute unless data storage secret_milestones:deaths p$(id).sonic_boom run data modify storage secret_milestones:tmp lx append value {text:"Grito del Warden"}
$execute unless data storage secret_milestones:deaths p$(id).spear run data modify storage secret_milestones:tmp lx append value {text:"Lanza"}
$execute unless data storage secret_milestones:deaths p$(id).spit run data modify storage secret_milestones:tmp lx append value {text:"Escupitajo de llama"}
$execute unless data storage secret_milestones:deaths p$(id).stalagmite run data modify storage secret_milestones:tmp lx append value {text:"Estalagmita"}
$execute if score #diff sm.calc matches 3 unless data storage secret_milestones:deaths p$(id).starve run data modify storage secret_milestones:tmp lx append value {text:"Hambre"}
$execute unless data storage secret_milestones:deaths p$(id).sting run data modify storage secret_milestones:tmp lx append value {text:"Abeja"}
$execute unless data storage secret_milestones:deaths p$(id).sulfur_cube_hot run data modify storage secret_milestones:tmp lx append value {text:"Cubo de azufre caliente"}
$execute unless data storage secret_milestones:deaths p$(id).sweet_berry_bush run data modify storage secret_milestones:tmp lx append value {text:"Bayas dulces"}
$execute unless data storage secret_milestones:deaths p$(id).thorns run data modify storage secret_milestones:tmp lx append value {text:"Espinas"}
$execute unless data storage secret_milestones:deaths p$(id).thrown run data modify storage secret_milestones:tmp lx append value {text:"Bola de hielo"}
$execute unless data storage secret_milestones:deaths p$(id).trident run data modify storage secret_milestones:tmp lx append value {text:"Tridente"}
$execute unless data storage secret_milestones:deaths p$(id).unattributed_fireball run data modify storage secret_milestones:tmp lx append value {text:"Bola de fuego de dispensador"}
$execute unless data storage secret_milestones:deaths p$(id).wind_charge run data modify storage secret_milestones:tmp lx append value {text:"Carga de viento"}
$execute unless data storage secret_milestones:deaths p$(id).wither run data modify storage secret_milestones:tmp lx append value {text:"Efecto Wither"}
$execute unless data storage secret_milestones:deaths p$(id).wither_skull run data modify storage secret_milestones:tmp lx append value {text:"Calavera del Wither"}
