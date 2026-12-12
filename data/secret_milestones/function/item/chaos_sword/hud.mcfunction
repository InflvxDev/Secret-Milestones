# Interno: como el jugador. Muestra el combo en la barra de acción, con el color del tramo.
execute if score #tier sm.calc matches 0 run title @s actionbar [{text:"Caos ",color:"gray"},{text:"x",color:"gray"},{score:{name:"@s",objective:"sm.combo"},color:"white"}]
execute if score #tier sm.calc matches 1 run title @s actionbar [{text:"Caos ",color:"light_purple"},{text:"x",color:"light_purple"},{score:{name:"@s",objective:"sm.combo"},color:"white"},{text:"  Nv. 2",color:"light_purple"}]
execute if score #tier sm.calc matches 2 run title @s actionbar [{text:"Caos ",color:"dark_purple",bold:true},{text:"x",color:"dark_purple"},{score:{name:"@s",objective:"sm.combo"},color:"white"},{text:"  Nv. 3",color:"dark_purple"}]
execute if score #tier sm.calc matches 3 run title @s actionbar [{text:"CAOS ",color:"dark_red",bold:true},{text:"x",color:"dark_red"},{score:{name:"@s",objective:"sm.combo"},color:"white"},{text:"  Nv. MAX",color:"red",bold:true}]
