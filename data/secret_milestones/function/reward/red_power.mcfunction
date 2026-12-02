# Recompensa del hito 9. Si la cambias, cambia también su item en milestone/registry.
# Una llave de bóveda: consumable hace que el clic derecho (al aire o agachado sobre un bloque) cuente como usarla
# (advancement/red_power_use), y nunca se gasta. Las bóvedas la rechazan como llave (no es idéntica a una normal).
# custom_data es lo que reconocen item/red_power y el resource pack (textura roja, distinta de la CleptoKey).
give @s minecraft:trial_key[minecraft:custom_name={text:"RedKeyStone",color:"red",italic:false},minecraft:enchantment_glint_override=true,minecraft:lore=[{text:"La herramienta perfecta del jugador técnico.",color:"gray",italic:true},{text:"Ningún circuito vuelve a mirar al lado equivocado.",color:"gray",italic:true}],minecraft:max_stack_size=1,minecraft:consumable={consume_seconds:100000,animation:"none",has_consume_particles:false},minecraft:custom_data={secret_milestones:"red_power"}] 1
