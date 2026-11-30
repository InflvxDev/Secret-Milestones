# Interno: devuelve el Return by Death a la mano principal de @s (la soltó de ahí con Q).
# Si lo cambias, cambia también reward/return_by_death.
item replace entity @s weapon.mainhand with minecraft:recovery_compass[minecraft:custom_name={text:"Return by Death",color:"#9B59D0",italic:false},minecraft:lore=[{text:"Suéltala (Q): vuelves a donde moriste",color:"gray",italic:false},{text:"Una vez por muerte. No se pierde al morir.",color:"gray",italic:false}],minecraft:max_stack_size=1,minecraft:enchantment_glint_override=true,minecraft:custom_data={secret_milestones:"return_by_death"}]
