# Interno: recompensa y aviso a @s. El aviso a todo el servidor está en check_run.
# También lo usa "Probar hito" del panel, por eso aquí no se marca como obtenido.
function secret_milestones:reward/platinum_relic
# Título, chat, sonidos y partículas: los pone la ceremonia (ceremony/), el anuncio en announce
function secret_milestones:ceremony/start {id:"platinum"}
