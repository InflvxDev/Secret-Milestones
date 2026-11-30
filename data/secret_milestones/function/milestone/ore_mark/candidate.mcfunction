# Interno: en una mena donde pudo quedar la colocada. El marker solo sirve para leer las coordenadas
# (milestone/debris_beacon/locate) y se borra en el mismo comando.
execute align xyz summon minecraft:marker run function secret_milestones:milestone/debris_beacon/locate
function secret_milestones:gen/ore_kind
function secret_milestones:milestone/ore_mark/mark with storage secret_milestones:tmp pl
