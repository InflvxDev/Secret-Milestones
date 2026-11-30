# Interno: {id}. Formas que lleva, para el panel y StatsCraft (#c). Fuera de Difícil el hambre no se
# pide y se cuenta como hecha, así la meta es siempre la misma (#death_total).
$execute store result score #c sm.calc run data get storage secret_milestones:deaths p$(id)
execute store result score #diff sm.calc run difficulty
$execute unless score #diff sm.calc matches 3 unless data storage secret_milestones:deaths p$(id).starve run scoreboard players add #c sm.calc 1
