# Recompensa del hito 4. Si la cambias, cambia también su item en milestone/registry.
# custom_data es lo que reconoce advancement/master_key_use. Las bóvedas la rechazan como llave (no es idéntica
# a una normal), así nunca se gasta: la abre item/master_key/open. consumable hace que el clic derecho al aire
# o en una bóveda inactiva "use" la llave (dura tanto que nunca se termina).
give @s minecraft:ominous_trial_key[minecraft:custom_name={text:"TheMasterKey",color:"#4FD8C8",italic:false},minecraft:lore=[{text:"Clic derecho en una bóveda: la abre",color:"gray",italic:false},{text:"Normal u ominosa, aunque ya la hayas abierto",color:"gray",italic:false},{text:"Recarga: 5 min (normal) / 10 min (ominosa)",color:"dark_gray",italic:false}],minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1,minecraft:consumable={consume_seconds:100000,animation:"none",has_consume_particles:false},minecraft:custom_data={secret_milestones:"master_key"}] 1
