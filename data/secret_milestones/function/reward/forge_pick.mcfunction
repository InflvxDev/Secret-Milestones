# Recompensa del hito 16. Si la cambias, cambia también su item en milestone/registry.
# custom_data es lo que reconocen las tablas de botín de las menas de hierro, oro y cobre (loot_table/blocks/,
# generadas por tools/generate.py): con este pico sueltan el lingote en vez del material crudo.
give @s minecraft:netherite_pickaxe[minecraft:custom_name={text:"Forge Pick",color:"#FF7A1A",italic:false},minecraft:lore=[{text:"Funde al minar: hierro, oro y cobre",color:"gray",italic:false},{text:"salen como lingotes",color:"gray",italic:false}],minecraft:enchantments={"minecraft:fortune":3,"minecraft:efficiency":5},minecraft:unbreakable={},minecraft:custom_data={secret_milestones:"forge_pick"}] 1
