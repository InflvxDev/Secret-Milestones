# Interno: @s se puso la Aegis Heart (no la tenía desde hace 10 s). Un latido dorado en el pecho.
execute at @s run playsound minecraft:block.beacon.power_select player @s ~ ~ ~ 0.5 1.6
execute at @s run playsound minecraft:entity.warden.heartbeat player @s ~ ~ ~ 0.8 1.4
execute at @s run particle minecraft:dust{color:[1.0,0.85,0.2],scale:1.0} ~ ~1.1 ~ 0.35 0.35 0.35 0 16
execute at @s run particle minecraft:wax_on ~ ~1.1 ~ 0.4 0.4 0.4 0 6
