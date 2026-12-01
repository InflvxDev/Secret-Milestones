# Interno: {id}. Cuántos biomas y estructuras lleva @s (0 si es nuevo).
$function secret_milestones:milestone/explore_all/sum {id:$(id)}
scoreboard players operation @s sm.exp = #s sm.calc
