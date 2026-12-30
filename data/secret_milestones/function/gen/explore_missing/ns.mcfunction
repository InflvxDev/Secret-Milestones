# GENERADO por tools/generate.py: no editar a mano
# Interno: {id}. Estructuras del Nether que le faltan al jugador -> tmp lx
$execute unless data storage secret_milestones:explore p$(id).ns.bastion_remnant run data modify storage secret_milestones:tmp lx append value {text:"Bastión en ruinas"}
$execute unless data storage secret_milestones:explore p$(id).ns.fortress run data modify storage secret_milestones:tmp lx append value {text:"Fortaleza del Nether"}
$execute unless data storage secret_milestones:explore p$(id).ns.nether_fossil run data modify storage secret_milestones:tmp lx append value {text:"Fósil del Nether"}
$execute unless data storage secret_milestones:explore p$(id).ns.ruined_portal_nether run data modify storage secret_milestones:tmp lx append value {text:"Portal en ruinas del Nether"}
