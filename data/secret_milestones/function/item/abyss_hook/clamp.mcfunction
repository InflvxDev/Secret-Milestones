# Interno: si el empuje (#wx, #wy, #wz) pasa de 3 bloques por tick (300, al cuadrado 90000), lo achica a 3/4 y
# vuelve a mirar
scoreboard players operation #n sm.calc = #wx sm.calc
scoreboard players operation #n sm.calc *= #wx sm.calc
scoreboard players operation #a sm.calc = #wy sm.calc
scoreboard players operation #a sm.calc *= #wy sm.calc
scoreboard players operation #n sm.calc += #a sm.calc
scoreboard players operation #a sm.calc = #wz sm.calc
scoreboard players operation #a sm.calc *= #wz sm.calc
scoreboard players operation #n sm.calc += #a sm.calc
execute if score #n sm.calc matches ..90000 run return 0
scoreboard players operation #wx sm.calc *= #3 sm.calc
scoreboard players operation #wy sm.calc *= #3 sm.calc
scoreboard players operation #wz sm.calc *= #3 sm.calc
scoreboard players operation #wx sm.calc /= #4 sm.calc
scoreboard players operation #wy sm.calc /= #4 sm.calc
scoreboard players operation #wz sm.calc /= #4 sm.calc
function secret_milestones:item/abyss_hook/clamp
