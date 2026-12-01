# Interno: {u}. Una sola ceremonia por jugador: reemplaza la anterior si quedó alguna
$data remove storage secret_milestones:cer list[{u:$(u)}]
data modify storage secret_milestones:cer list append from storage secret_milestones:tmp cs
