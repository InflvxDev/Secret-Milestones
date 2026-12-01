# Interno: {c, k}. @s está en el bioma o la estructura k (de la categoría c: ob/nb/eb biomas, os/ns/es
# estructuras del Overworld, el Nether y el End). gen/explore_scan dejó su id en tmp ex.
$data modify storage secret_milestones:tmp ex.c set value "$(c)"
$data modify storage secret_milestones:tmp ex.k set value "$(k)"
function secret_milestones:milestone/explore_all/hit_run with storage secret_milestones:tmp ex
