# Recompensa del hito 1. Si la cambias, cambia también su item en milestone/registry.
# custom_data es lo que reconoce milestone/loot_500/on_open. Las bóvedas solo aceptan una llave idéntica a la
# normal (mismos componentes): con nombre y custom_data la rechazan, así no se gasta por accidente.
give @s minecraft:trial_key[minecraft:custom_name={text:"CleptoKey",color:"#C8963E",italic:false},minecraft:lore=[{text:"El caballero ladrón nunca se lleva la mitad.",color:"gray",italic:true},{text:"Donde nadie ha mirado, toma el doble.",color:"gray",italic:true},{text:"— A. L.",color:"dark_gray",italic:true}],minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1,minecraft:custom_data={secret_milestones:"cleptokey"}] 1
