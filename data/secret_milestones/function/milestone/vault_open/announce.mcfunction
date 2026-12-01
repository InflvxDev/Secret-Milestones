# Interno: título y mensaje del hito, en el momento de la revelación de la ceremonia (ceremony/climax).
# Solo lo ve @s, para no revelar el secreto.
title @s times 10 80 20
title @s subtitle {text:"TheMasterKey",color:"#4FD8C8"}
title @s title {text:"¡Hito secreto!",color:"gold",bold:true}
tellraw @s [{text:""},{text:"¡Hito secreto descubierto! ",color:"gold",bold:true},{text:"Abriste 100 bóvedas normales y 30 ominosas. Recompensa: ",color:"gray"},{text:"TheMasterKey",color:"#4FD8C8"},{text:". Abre cualquier bóveda, normal u ominosa, aunque ya la hayas abierto, y nunca se gasta.",color:"gray"}]
