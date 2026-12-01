# Interno: @s acaba de entrar (o se recargó el datapack)
scoreboard players set @s sm.leave 0
# Si salió en medio de una ceremonia, no sigue al volver (y su hito siguiente ya no espera)
scoreboard players set @s sm.cer 0
# Si salió mientras cargaba el destino de la Fruta Interdimensional, ese viaje se cancela
execute if score @s sm.chw matches 1.. run function secret_milestones:item/dimension_chorus/done
# El permiso del panel no sobrevive a salir ni a /reload
function secret_milestones:admin/revoke
# El progreso vive en storage por UUID: los scores van por nombre y se perderían al cambiar de nick
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
function secret_milestones:player/identify with storage secret_milestones:tmp who
scoreboard players set @s sm.named 0
function secret_milestones:player/register
