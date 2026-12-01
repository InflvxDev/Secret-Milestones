# Interno: cada tick, para quien tiene la Fruta Interdimensional recargando (sm.chcd = tick del mundo en que termina).
execute store result score #cnow sm.calc run time query gametime
execute if score @s sm.chcd > #cnow sm.calc run return 0
function secret_milestones:item/dimension_chorus/ready
