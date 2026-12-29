# Interno: 1 si el corcho (@s) está quieto en los tres ejes. Se mira uno por uno: nbt={Motion:[0.0d,0.0d,0.0d]} da
# verdadero con que un solo eje valga 0 (así compara las listas el juego), y al lanzar recto (norte, sur, este u
# oeste exactos) el corcho se clavaba en el aire apenas salía.
execute store result score #a sm.calc run data get entity @s Motion[0] 10000
execute unless score #a sm.calc matches 0 run return fail
execute store result score #a sm.calc run data get entity @s Motion[1] 10000
execute unless score #a sm.calc matches 0 run return fail
execute store result score #a sm.calc run data get entity @s Motion[2] 10000
execute unless score #a sm.calc matches 0 run return fail
return 1
