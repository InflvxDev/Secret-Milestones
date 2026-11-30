# Interno: {t, s} con tmp m. Botón gris y sin acción: t = por qué, s = tachado (ya la recuperó)
$data modify storage secret_milestones:tmp ui.actions append value {width:150,label:{text:"",color:"dark_gray",strikethrough:$(s),extra:[{text:""}]},tooltip:{text:"$(t)",color:"gray"}}
data modify storage secret_milestones:tmp ui.actions[-1].label.extra[0].text set from storage secret_milestones:tmp m.name
