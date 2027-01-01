# Interno: {k, n}. 1 si @s minó al menos n bloques k
$return run execute if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:type_specific/player":{"stats":[{"type":"minecraft:mined","stat":"minecraft:$(k)","value":{"min":$(n)}}]}}}
