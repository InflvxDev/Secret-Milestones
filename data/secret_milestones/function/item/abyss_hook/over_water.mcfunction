# Interno: en el corcho. 1 si está en agua o caería en ella: hasta 2 bloques más abajo, sin nada que lo frene en
# medio (las trampillas no cuentan: en las fish farms antiguas se abren y se cierran encima del agua). El agua se
# mira por fluido y no por bloque: así vale la que está dentro de una valla, una losa o una trampilla (waterlogged).
execute if predicate secret_milestones:in_water run return 1
execute positioned ~ ~-0.2 ~ if predicate secret_milestones:in_water run return 1
execute positioned ~ ~-1 ~ if predicate secret_milestones:in_water if block ~ ~1 ~ #secret_milestones:hook_fall run return 1
execute positioned ~ ~-2 ~ if predicate secret_milestones:in_water if block ~ ~2 ~ #secret_milestones:hook_fall if block ~ ~1 ~ #secret_milestones:hook_fall run return 1
return fail
