# Interno: título y mensaje del hito, en el momento de la revelación de la ceremonia (ceremony/climax).
# Solo lo ve @s, para no revelar el secreto.
title @s times 10 80 20
title @s subtitle {text:"Anzuelo del Abismo",color:"blue"}
title @s title {text:"¡Hito secreto!",color:"blue",bold:true}
tellraw @s [{text:""},{text:"¡Hito secreto descubierto! ",color:"blue",bold:true},{text:"Pescaste 500 tesoros. Recompensa: ",color:"gray"},{text:"Anzuelo del Abismo",color:"blue"},{text:". Con él pescas tesoros sin aguas abiertas.",color:"gray"}]
