# Interno: título y mensaje del hito, en el momento de la revelación de la ceremonia (ceremony/climax).
# Solo lo ve @s, para no revelar el secreto.
title @s times 10 80 20
title @s subtitle {text:"CleptoKey",color:"#C8963E"}
title @s title {text:"¡Hito secreto!",color:"gold",bold:true}
tellraw @s [{text:""},{text:"¡Hito secreto descubierto! ",color:"gold",bold:true},{text:"Abriste cientos de cofres de botín. Recompensa: ",color:"gray"},{text:"CleptoKey",color:"#C8963E"},{text:". En la segunda mano, los cofres que nadie había abierto te dan el doble de botín.",color:"gray"}]
