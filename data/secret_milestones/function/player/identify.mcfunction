# Interno: {u}. Le da a @s su id y carga su progreso.
$execute unless data storage secret_milestones:players list[{u:$(u)}] run function secret_milestones:player/create with storage secret_milestones:tmp who
$execute store result score @s sm.id run data get storage secret_milestones:players list[{u:$(u)}].id
$data modify storage secret_milestones:tmp who.id set from storage secret_milestones:players list[{u:$(u)}].id
function secret_milestones:milestone/stone_1m/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/bow_all/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/death_all/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/loot_500/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/vault_open/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/villager_deal/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/debris_beacon/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/treasure_500/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/farlands/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/redstone_1000/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/life_1000/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/log_100k/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/ore_mine/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/deep_mine/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/soil_250k/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/movement/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/hurt/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/harvest/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/feast_500/restore with storage secret_milestones:tmp who
function secret_milestones:milestone/explore_all/restore with storage secret_milestones:tmp who
