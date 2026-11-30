# Interno: {d, kx, ky, kz, x, y, z, b, k}. Solo las anotadas de la misma mena que se minó (b = k).
# Sin chunk cargado no se puede saber: se deja.
$execute if data storage secret_milestones:tmp near{b:"$(k)"} in $(d) if loaded $(x) $(y) $(z) unless block $(x) $(y) $(z) minecraft:$(b) run function secret_milestones:milestone/ore_mark/consume with storage secret_milestones:tmp near
