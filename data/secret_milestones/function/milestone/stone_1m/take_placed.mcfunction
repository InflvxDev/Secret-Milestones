# Interno: {k}. Pasa lo colocado de un tipo de piedra a sm.placed (on_place lo anota para el panel).
$scoreboard players operation @s sm.placed += @s sm.qp.$(k)
$scoreboard players reset @s sm.qp.$(k)
