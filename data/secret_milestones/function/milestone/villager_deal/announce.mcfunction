# Interno: título y mensaje del hito, en el momento de la revelación de la ceremonia (ceremony/climax).
# Solo lo ve @s, para no revelar el secreto.
title @s times 10 80 20
title @s subtitle {text:"Control Gem",color:"#2BD96B"}
title @s title {text:"¡Hito secreto!",color:"gold",bold:true}
tellraw @s [{text:""},{text:"¡Hito secreto descubierto! ",color:"gold",bold:true},{text:"Hiciste 20.000 trades, curaste 200 aldeanos zombi y mataste 1000 aldeanos. Recompensa: ",color:"gray"},{text:"Control Gem",color:"#2BD96B"},{text:". En la mano te da Héroe de la aldea V, y al soltarla hace retroceder el tiempo: repone el stock de los aldeanos a 32 bloques (recarga de 5 min).",color:"gray"}]
