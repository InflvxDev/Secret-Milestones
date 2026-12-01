# Interno: como cada flecha nueva (cualquiera, una sola vez). Si salió del Españita Chaos Bow lleva estela (sm.carrow).
# El arco que dispara es el de la mano principal; el de la segunda mano solo si en la principal no hay arco.
tag @s add sm.aseen
execute if function secret_milestones:item/chaos_bow/from_bow run tag @s add sm.carrow
