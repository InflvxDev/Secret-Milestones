# Recompensa del hito 1. Si la cambias, cambia también su item en milestone/registry.
# custom_data es lo que reconoce milestone/loot_500/on_open. Las bóvedas solo aceptan una llave idéntica a la
# normal (mismos componentes): con nombre y custom_data la rechazan, así no se gasta por accidente.
give @s minecraft:trial_key[minecraft:custom_name={text:"CleptoKey",color:"#C8963E",italic:false},minecraft:lore=[{text:"En la segunda mano: doble botín en",color:"gray",italic:false},{text:"los cofres que nadie había abierto",color:"gray",italic:false},{text:"No abre bóvedas",color:"dark_gray",italic:false}],minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1,minecraft:custom_data={secret_milestones:"cleptokey"}] 1
