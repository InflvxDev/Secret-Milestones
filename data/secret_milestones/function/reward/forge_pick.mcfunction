# Recompensa del hito 18. Si la cambias, cambia también su item en milestone/registry.
# Fundición: custom_data es lo que reconocen las tablas de botín de loot_table/blocks/ (generadas por
# tools/generate.py): con este pico todo lo horneable sale ya fundido (arena -> vidrio, hierro crudo -> lingote...).
give @s minecraft:netherite_pickaxe[minecraft:custom_name={text:"Forge Pick",color:"#FF7A1A",italic:false},minecraft:lore=[{text:"Fundición",color:"gray",italic:false}],minecraft:enchantments={"minecraft:fortune":3,"minecraft:efficiency":5},minecraft:unbreakable={},minecraft:custom_data={secret_milestones:"forge_pick"}] 1
