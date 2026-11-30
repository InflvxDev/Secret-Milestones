# GENERADO por tools/generate.py: no editar a mano
# Interno: {id}. Fila del panel
$execute store result storage secret_milestones:tmp row.done int 1 run data get storage secret_milestones:ores p$(id).done
$execute store result storage secret_milestones:tmp row.coal_ore int 1 run data get storage secret_milestones:ores p$(id).coal_ore
$execute store result storage secret_milestones:tmp row.copper_ore int 1 run data get storage secret_milestones:ores p$(id).copper_ore
$execute store result storage secret_milestones:tmp row.iron_ore int 1 run data get storage secret_milestones:ores p$(id).iron_ore
$execute store result storage secret_milestones:tmp row.redstone_ore int 1 run data get storage secret_milestones:ores p$(id).redstone_ore
$execute store result storage secret_milestones:tmp row.lapis_ore int 1 run data get storage secret_milestones:ores p$(id).lapis_ore
$execute store result storage secret_milestones:tmp row.gold_ore int 1 run data get storage secret_milestones:ores p$(id).gold_ore
$execute store result storage secret_milestones:tmp row.emerald_ore int 1 run data get storage secret_milestones:ores p$(id).emerald_ore
function secret_milestones:gen/ore_progress_text with storage secret_milestones:tmp row
