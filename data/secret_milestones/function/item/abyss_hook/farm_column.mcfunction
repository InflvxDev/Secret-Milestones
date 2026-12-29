# Interno: una columna de in_farm (de 2 bloques más abajo a 2 más arriba). Anota si hay agua (#fw) y piezas (#fp).
execute positioned ~ ~-2 ~ if predicate secret_milestones:in_water run scoreboard players set #fw sm.calc 1
execute if block ~ ~-2 ~ #secret_milestones:hook_farm run scoreboard players set #fp sm.calc 1
execute positioned ~ ~-1 ~ if predicate secret_milestones:in_water run scoreboard players set #fw sm.calc 1
execute if block ~ ~-1 ~ #secret_milestones:hook_farm run scoreboard players set #fp sm.calc 1
execute positioned ~ ~ ~ if predicate secret_milestones:in_water run scoreboard players set #fw sm.calc 1
execute if block ~ ~ ~ #secret_milestones:hook_farm run scoreboard players set #fp sm.calc 1
execute positioned ~ ~1 ~ if predicate secret_milestones:in_water run scoreboard players set #fw sm.calc 1
execute if block ~ ~1 ~ #secret_milestones:hook_farm run scoreboard players set #fp sm.calc 1
execute positioned ~ ~2 ~ if predicate secret_milestones:in_water run scoreboard players set #fw sm.calc 1
execute if block ~ ~2 ~ #secret_milestones:hook_farm run scoreboard players set #fp sm.calc 1
