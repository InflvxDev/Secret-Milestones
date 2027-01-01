# Interno: {k}. Pasa lo minado de un tipo de piedra a sm.mined, con la stone: comparten progreso y cupo por zona.
$scoreboard players operation @s sm.mined += @s sm.q.$(k)
$scoreboard players reset @s sm.q.$(k)
