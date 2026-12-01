# Recompensa del hito 24. Si la cambias, cambia también su item en milestone/registry.
# custom_data es lo que reconoce advancement/relic_use. consumable hace que el clic derecho "use" el relicario
# (dura tanto que nunca se termina).
give @s minecraft:nether_star[minecraft:custom_name={text:"Relicario de Platino",color:"#E5E4E2",italic:false},minecraft:lore=[{text:"Clic derecho: recupera una recompensa",color:"gray",italic:false},{text:"de hito que hayas perdido",color:"gray",italic:false},{text:"Cada una, una sola vez",color:"dark_gray",italic:false}],minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1,minecraft:consumable={consume_seconds:100000,animation:"none",has_consume_particles:false},minecraft:custom_data={secret_milestones:"platinum_relic"}] 1
