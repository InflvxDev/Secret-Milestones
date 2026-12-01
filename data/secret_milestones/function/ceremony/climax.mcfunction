# Interno: {id, c, p, s}. La revelación: título y chat, la fanfarria, el estallido y lo propio del hito.
$function secret_milestones:milestone/$(id)/announce
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
$playsound $(s) master @s ~ ~ ~ 0.8 1
particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.45 90 force @s
particle minecraft:firework ~ ~1.2 ~ 0.1 0.1 0.1 0.2 30 force @s
$particle minecraft:dust{color:$(c),scale:1.6} ~ ~1 ~ 0.6 0.8 0.6 0 30 force @s
$particle $(p) ~ ~1 ~ 0.5 0.7 0.5 0.08 25 force @s
