# Interno: {id}. Fila del panel.
$execute store result storage secret_milestones:tmp row.n int 1 run data get storage secret_milestones:vaults p$(id).n
$execute store result storage secret_milestones:tmp row.o int 1 run data get storage secret_milestones:vaults p$(id).o
function secret_milestones:milestone/vault_open/progress_text with storage secret_milestones:tmp row
