# Interno: {u}. Su nombre (el último que se le vio), o ? si no se conoce
$data modify storage secret_milestones:tmp on set from storage secret_milestones:players list[{u:$(u)}].n
