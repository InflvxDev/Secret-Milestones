#!/usr/bin/env python3
"""Secret-Milestones - genera lo repetitivo de los hitos 1, 3, 5, 6, 8, 9, 10, 11, 12, 14, 15, 17, 18, 19 y 21.

Hito 3 (Return by Death): advancement/death.json, gen/death_* y tags/damage_type/death/ (formas de morir).
Hito 1 (CleptoKey): advancement/loot_open.json y gen/loot_hits (cofres de botín).
Hito 5 (Españita Chaos Bow): advancement/bow_kill.json y gen/bow_*.
Hito 11 (Debris Finder): advancement/debris_place.json, gen/debris_* y gen/radar.
Hito 9 (RedKeyStone): gen/red_* (lista de componentes y qué gira la llave).
Hito 8 (Woodozer): gen/log_*, gen/fell_start y gen/fell/ (tipos de tronco y la tala).
Hito 18 (Forge Pick): gen/ore_*, loot_table/blocks/ (lo que funde el pico, copiado del jar de Minecraft)
  y tags/item/forge_out.json (lo que sale fundido, para el humo).
Hito 19 (DeepMine Crown): gen/deep_* (bloques, metas y la fila del panel).
Hito 10 (Chunk Destroyer): gen/stone_* (las piedras que cuentan además de la stone).
Hito 6 (Terra Magnet): gen/soil_* y tags/item/soil.json (bloques blandos y lo que atrae).
Hito 14 (Dash Shadow): enchantment/dash.json (el empuje del dash en cada dirección).
Hito 17 (Aegis Heart): advancement/hurt_*, gen/hurt_* y tags/entity_type/ (tramos de daño y atacantes).
Hito 12 (Thorfinn Harvest): gen/harvest_*, tags/block/harvest_* y tags/item/harvest_* (cultivos, metas y la cadena).
Hito 15 (Eternal Feast): gen/feast_* (lista de comidas y el ítem, que se vuelve a llenar al comerlo).
Hito 21 (Fruta Interdimensional): gen/explore_*, predicate/explore/ (biomas y estructuras) y gen/chorus_* (el ítem,
  que se vuelve a llenar al comerlo, y dónde aterriza).
Hito 2 (Anzuelo del Abismo): enchantment/grapple.json y gen/grapple_* (el impulso del gancho).
Hitos 4 y 16 (TheMasterKey, Control Gem): gen/cd/ (se ven apagadas mientras recargan) y gen/clock_* (el reloj de la gema).
Lore: gen/relore* (las recompensas con el lore viejo pasan al nuevo).
Hito 24 (Platino): gen/platinum* (cuenta los otros hitos), gen/reward_has/, gen/reward_ender/ y gen/guard* (objetos de hito).
Uso: python tools/generate.py

Casos especiales:
  enderman           solo recibe flechas montado (bote, vagoneta): regla normal
  breeze, wither     inmunes a flechas: se rematan a golpes con el arco (MELEE)

No entran (con ellos el hito sería imposible en survival):
  creaking           el natural solo muere al romper su corazón
  giant, illusioner  no aparecen en survival
"""
import json
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NS = "secret_milestones"

MOBS = """
allay armadillo axolotl bat bee blaze bogged breeze camel camel_husk cat cave_spider
chicken cod copper_golem cow creeper dolphin donkey drowned elder_guardian
ender_dragon enderman endermite evoker fox frog frostbite ghast glow_squid goat guardian
happy_ghast hoglin horse husk iron_golem llama magma_cube mooshroom mule
nautilus ocelot panda parched parrot phantom pig piglin piglin_brute pillager
polar_bear pufferfish rabbit ravager salmon sheep shulker silverfish skeleton
skeleton_horse slime sniffer snow_golem spider squid stray strider sulfur_cube
tadpole trader_llama tropical_fish turtle vex villager vindicator
wandering_trader warden witch wither wither_skeleton wolf zoglin zombie zombie_horse
zombie_nautilus zombie_villager zombified_piglin
""".split()

# Los mismos, de más fácil a más difícil de encontrar y matar: StatsCraft muestra los primeros 30 que faltan
MOBS_EASY = """
cow pig sheep chicken zombie skeleton spider creeper squid cod salmon rabbit horse bat drowned
bee donkey wolf villager iron_golem fox slime husk stray glow_squid dolphin zombie_villager enderman witch cat
goat llama frog turtle tadpole tropical_fish pufferfish armadillo camel polar_bear ocelot parrot panda axolotl
mooshroom sniffer snow_golem copper_golem allay mule wandering_trader trader_llama cave_spider silverfish
bogged parched phantom pillager nautilus sulfur_cube frostbite
zombified_piglin piglin hoglin magma_cube strider ghast blaze wither_skeleton piglin_brute happy_ghast
endermite shulker breeze guardian vindicator evoker vex ravager
camel_husk zombie_horse skeleton_horse zombie_nautilus zoglin elder_guardian ender_dragon wither warden
""".split()
assert sorted(MOBS_EASY) == sorted(MOBS), "MOBS_EASY y MOBS no tienen los mismos mobs"

# Nombres para la lista de lo que falta en StatsCraft: los oficiales de Minecraft en español de México (es_mx, 26.4).
# Van escritos y no como traducción porque los resource packs de interfaces (Recolourful Containers...) cambian el
# nombre de los mobs con inventario por un carácter que dibuja el menú, y en la lista salía un hueco.
MOB_NAMES = {
    "cow": "Vaca", "pig": "Cerdo", "sheep": "Oveja", "chicken": "Gallina", "zombie": "Zombi",
    "skeleton": "Esqueleto", "spider": "Araña", "creeper": "Creeper", "squid": "Calamar", "cod": "Bacalao",
    "salmon": "Salmón", "rabbit": "Conejo", "horse": "Caballo", "bat": "Murciélago", "drowned": "Ahogado",
    "bee": "Abeja", "donkey": "Burro", "wolf": "Lobo", "villager": "Aldeano", "iron_golem": "Gólem de hierro",
    "fox": "Zorro", "slime": "Slime", "husk": "Disecado", "stray": "Errante", "glow_squid": "Calamar luminoso",
    "dolphin": "Delfín", "zombie_villager": "Aldeano zombi", "enderman": "Enderman", "witch": "Bruja",
    "cat": "Gato", "goat": "Cabra", "llama": "Llama", "frog": "Rana", "turtle": "Tortuga",
    "tadpole": "Renacuajo", "tropical_fish": "Pez tropical", "pufferfish": "Pez globo",
    "armadillo": "Armadillo", "camel": "Camello", "polar_bear": "Oso polar", "ocelot": "Ocelote",
    "parrot": "Loro", "panda": "Panda", "axolotl": "Ajolote", "mooshroom": "Mooshroom", "sniffer": "Sniffer",
    "snow_golem": "Gólem de nieve", "copper_golem": "Gólem de cobre", "allay": "Allay", "mule": "Mula",
    "wandering_trader": "Comerciante nómada", "trader_llama": "Llama de comerciante",
    "cave_spider": "Araña de cueva", "silverfish": "Pez de plata", "bogged": "Ciénago", "parched": "Momificado",
    "phantom": "Phantom", "pillager": "Saqueador", "nautilus": "Nautilo", "sulfur_cube": "Cubo de azufre",
    "frostbite": "Escarchado", "zombified_piglin": "Piglin zombificado", "piglin": "Piglin", "hoglin": "Hoglin",
    "magma_cube": "Cubo de magma", "strider": "Strider", "ghast": "Ghast", "blaze": "Blaze",
    "wither_skeleton": "Esqueleto del Wither", "piglin_brute": "Piglin bruto", "happy_ghast": "Ghast feliz",
    "endermite": "Endermite", "shulker": "Shulker", "breeze": "Breeze", "guardian": "Guardián",
    "vindicator": "Vindicador", "evoker": "Evocador", "vex": "Vex", "ravager": "Devastador",
    "camel_husk": "Camello disecado", "zombie_horse": "Caballo zombi", "skeleton_horse": "Caballo esquelético",
    "zombie_nautilus": "Nautilo zombi", "zoglin": "Zoglin", "elder_guardian": "Guardián anciano",
    "ender_dragon": "Enderdragón", "wither": "Wither", "warden": "Warden",
}
assert sorted(MOB_NAMES) == sorted(MOBS), "MOB_NAMES y MOBS no tienen los mismos mobs"

# Solo estos se rematan con un golpe directo, con el arco en la mano principal
MELEE = {"breeze", "wither"}

HEADER = "# GENERADO por tools/generate.py: no editar a mano\n"


def is_type(mob):
    return {
        "type": "minecraft:entity_properties",
        "entity": "this",
        "predicate": {"minecraft:entity_type": "minecraft:" + mob},
    }


def criterion(mob):
    if mob in MELEE:
        return {
            "trigger": "minecraft:player_killed_entity",
            "conditions": {
                "entity": is_type(mob),
                "killing_blow": {
                    # Este tag deja fuera Espinas, que también es daño directo del jugador
                    "tags": [{"id": "#minecraft:is_player_attack", "expected": True}],
                    "direct_entity": {
                        "minecraft:entity_type": "minecraft:player",
                        "minecraft:equipment": {"mainhand": {"items": "minecraft:bow"}},
                    },
                },
            },
        }
    if mob == "ender_dragon":
        # La flecha le da a una parte del dragón y killed_by_arrow no salta:
        # se mira el golpe final y el arma guardada en la flecha.
        return {
            "trigger": "minecraft:player_killed_entity",
            "conditions": {
                "entity": is_type(mob),
                "killing_blow": {
                    "tags": [{"id": "#minecraft:is_projectile", "expected": True}],
                    "source_entity": {"minecraft:entity_type": "minecraft:player"},
                    "direct_entity": {
                        "minecraft:entity_type": "#minecraft:arrows",
                        "minecraft:nbt": '{weapon:{id:"minecraft:bow"}}',
                    },
                },
            },
        }
    # Solo salta si la flecha dio el golpe final, y revisa el arma antes que el mob
    return {
        "trigger": "minecraft:killed_by_arrow",
        "conditions": {
            "fired_from_weapon": {"items": "minecraft:bow"},
            "victims": [is_type(mob)],
        },
    }


def write(path, text):
    path = os.path.join(ROOT, path)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)


def generate(folder, mobs):
    base = os.path.join(folder, "data", NS)
    # Sin display: no sale aviso ni aparece en la pantalla de logros.
    # Con un solo mob basta para completarlo; on_kill lo anota y lo revoca.
    advancement = {
        "criteria": {m: criterion(m) for m in mobs},
        "requirements": [mobs],
        "rewards": {"function": f"{NS}:milestone/bow_all/on_kill"},
    }
    write(os.path.join(base, "advancement", "bow_kill.json"), json.dumps(advancement, indent=2) + "\n")

    hits = [HEADER + "# Qué mob completó el advancement\n"]
    for m in mobs:
        hits.append(
            f"execute if entity @s[advancements={{{NS}:bow_kill={{{m}=true}}}}] "
            f'run function {NS}:milestone/bow_all/hit {{m:"{m}"}}\n'
        )
    write(os.path.join(base, "function", "gen", "bow_hits.mcfunction"), "".join(hits))
    write(
        os.path.join(base, "function", "gen", "bow_goal.mcfunction"),
        HEADER + f"scoreboard players set #bow_goal sm.calc {len(mobs)}\n",
    )
    # Lo que le falta a un jugador (StatsCraft: link/missing)
    write(
        os.path.join(base, "function", "gen", "bow_missing.mcfunction"),
        HEADER + "# Interno: {id}. Mobs que le falta matar con arco al jugador -> tmp lx\n"
        + "".join(f'$execute unless data storage {NS}:bow p$(id)."{m}" run data modify storage {NS}:tmp lx append value '
                  + snbt({"text": MOB_NAMES[m]}) + "\n" for m in MOBS_EASY),
    )


# --- Hito 11: posición exacta del debris colocado
# placed_block evalúa con origen en el centro del bloque, así que la distancia al
# jugador en cada eje dice en qué franja [k, k+1) está. Quedan 8 bloques posibles
# (+ o - en cada eje) y debris_candidates prueba cuál es.
PLACE_REACH = 12
RADAR_RADIUS = 8


def generate_debris():
    base = os.path.join("data", NS)
    criteria, groups, hits = {}, [], [HEADER + "# En qué franja de cada eje quedó el bloque colocado\n"]
    for axis in "xyz":
        group = []
        for k in range(PLACE_REACH + 1):
            far = k == PLACE_REACH
            name = f"{axis}{k}"
            band = {"min": float(k)} if far else {"min": float(k), "max": k + 1 - 1e-9}
            criteria[name] = {
                "trigger": "minecraft:placed_block",
                "conditions": {
                    "location": {
                        "type": "minecraft:all_of",
                        "terms": [
                            {"type": "minecraft:match_block", "blocks": "minecraft:ancient_debris"},
                            {
                                "type": "minecraft:entity_properties",
                                "entity": "this",
                                "predicate": {"minecraft:distance": {axis: band}},
                            },
                        ],
                    }
                },
            }
            group.append(name)
            hits.append(
                f"execute if entity @s[advancements={{{NS}:debris_place={{{name}=true}}}}] "
                f'run function {NS}:milestone/debris_beacon/hit {{axis:"{axis}",o:"{k + 0.5 - 1e-6:.6f}",e:"{k + 0.5 + 1e-6:.6f}"}}\n'
            )
        groups.append(group)
    advancement = {
        "criteria": criteria,
        "requirements": groups,
        "rewards": {"function": f"{NS}:milestone/debris_beacon/on_place"},
    }
    write(os.path.join(base, "advancement", "debris_place.json"), json.dumps(advancement, indent=2) + "\n")
    write(os.path.join(base, "function", "gen", "debris_hits.mcfunction"), "".join(hits))

    # El predicate compara en float: a una millonésima del borde de una franja el bloque
    # puede ser el de al lado. Se prueba el punto normal y, solo si no, el del borde (xe, ye, ze).
    cand = [HEADER + "# Interno: {x, y, z, xe, ye, ze}. Los bloques donde pudo quedar, el más probable primero\n"]
    edges = sorted([(i, j, k) for i in (0, 1) for j in (0, 1) for k in (0, 1)], key=sum)
    for edge in edges:
        for sx in ("", "-"):
            for sy in ("", "-"):
                for sz in ("", "-"):
                    where = " ".join(
                        f"~{sign}$({axis}{'e' if e else ''})" for sign, axis, e in zip((sx, sy, sz), "xyz", edge)
                    )
                    cand.append(
                        f"$execute if score #found sm.calc matches 0 positioned {where} "
                        f"if block ~ ~ ~ minecraft:ancient_debris run function {NS}:milestone/debris_beacon/candidate\n"
                    )
    write(os.path.join(base, "function", "gen", "debris_candidates.mcfunction"), "".join(cand))

    around = [HEADER + "# Las 27 zonas alrededor del jugador, primero la suya\n"]
    zones = [(x, y, z) for x in (0, -1, 1) for y in (0, -1, 1) for z in (0, -1, 1)]
    for x, y, z in zones:
        around.append(
            f"execute if score #left sm.calc matches 1.. "
            f"run function {NS}:milestone/debris_beacon/scan {{x:{x},y:{y},z:{z}}}\n"
        )
    write(os.path.join(base, "function", "gen", "debris_around.mcfunction"), "".join(around))

    r = range(-RADAR_RADIUS, RADAR_RADIUS + 1)
    cells = [(x, y, z) for x in r for y in r for z in r if 0 < x * x + y * y + z * z <= RADAR_RADIUS ** 2]
    cells.sort(key=lambda c: (c[0] ** 2 + c[1] ** 2 + c[2] ** 2, abs(c[1]), c))
    radar = [HEADER + "# Del más cercano al más lejano: el primero que aparece es el más cercano\n"]
    for x, y, z in cells:
        parts = []
        for v, plus, minus in ((z, "al sur", "al norte"), (x, "al este", "al oeste"), (y, "arriba", "abajo")):
            if v:
                parts.append(f"{abs(v)} {plus if v > 0 else minus}")
        d = round((x * x + y * y + z * z) ** 0.5)
        radar.append(
            f"execute if block ~{x} ~{y} ~{z} minecraft:ancient_debris run return run "
            f'function {NS}:item/debris_finder/found {{x:{x},y:{y},z:{z},d:{d},t:"{" · ".join(parts)}"}}\n'
        )
    radar.append("return fail\n")
    write(os.path.join(base, "function", "gen", "radar.mcfunction"), "".join(radar))
    print(f"radar: {len(cells)} bloques")


# --- Hito 9: craftear 1000 de cada componente de redstone, y la llave RedKeyStone
# Sin el bloque de redstone: se craftea y descraftea en bucle con solo 9 de redstone.
# El crafter (bloque) no suma: no hay jugador que craftee.
RED_ITEMS = """
repeater comparator piston sticky_piston observer dispenser dropper hopper
redstone_torch redstone_lamp lever target daylight_detector tripwire_hook note_block crafter
""".split()
RED_GOAL = 1000

# La llave gira al siguiente valor de su dirección y deja igual los demás estados.
# (bloque, propiedad que gira, sus valores en orden, los demás estados, si cuelga de una pared)
# Lo que cuelga de una pared (palanca en la pared, gancho, antorcha) solo gira hacia donde tiene un bloque
# del que colgarse; si no hay ninguno, no gira.
SIX = ["north", "east", "south", "west", "up", "down"]
FOUR = ["north", "east", "south", "west"]
HOPPER = ["down", "north", "east", "south", "west"]
# El crafter: hacia dónde mira el frente y dónde queda la parte de arriba
CRAFTER = ["north_up", "east_up", "south_up", "west_up", "up_north", "up_east", "up_south", "up_west",
           "down_north", "down_east", "down_south", "down_west"]
BOOL = ["false", "true"]
WET = {"waterlogged": BOOL}
RAIL_STRAIGHT = ["north_south", "east_west"]
ROTATE = [
    ("repeater", "facing", FOUR, {"delay": ["1", "2", "3", "4"], "locked": BOOL, "powered": BOOL}, False),
    ("comparator", "facing", FOUR, {"mode": ["compare", "subtract"], "powered": BOOL}, False),
    # Extendido no: la cabeza quedaría suelta
    ("piston", "facing", SIX, {"extended": ["false"]}, False),
    ("sticky_piston", "facing", SIX, {"extended": ["false"]}, False),
    ("observer", "facing", SIX, {"powered": BOOL}, False),
    ("dispenser", "facing", SIX, {"triggered": BOOL}, False),
    ("dropper", "facing", SIX, {"triggered": BOOL}, False),
    ("hopper", "facing", HOPPER, {"enabled": BOOL}, False),
    ("crafter", "orientation", CRAFTER, {"crafting": BOOL, "triggered": BOOL}, False),
    ("lever", "facing", FOUR, {"face": ["floor", "ceiling"], "powered": BOOL}, False),
    ("lever", "facing", FOUR, {"face": ["wall"], "powered": BOOL}, True),
    ("tripwire_hook", "facing", FOUR, {"attached": BOOL, "powered": BOOL}, True),
    ("redstone_wall_torch", "facing", FOUR, {"lit": BOOL}, True),
    ("lightning_rod", "facing", SIX, {"powered": BOOL} | WET, False),
    ("calibrated_sculk_sensor", "facing", FOUR,
     {"sculk_sensor_phase": ["inactive", "active", "cooldown"], "power": [str(i) for i in range(16)]} | WET, False),
    # Rieles planos: de norte-sur a este-oeste, y las curvas giran un cuarto de vuelta. Los que suben no.
    ("rail", "shape", RAIL_STRAIGHT, WET, False),
    ("rail", "shape", ["south_east", "south_west", "north_west", "north_east"], WET, False),
    ("powered_rail", "shape", RAIL_STRAIGHT, {"powered": BOOL} | WET, False),
    ("detector_rail", "shape", RAIL_STRAIGHT, {"powered": BOOL} | WET, False),
    ("activator_rail", "shape", RAIL_STRAIGHT, {"powered": BOOL} | WET, False),
]
# Lo que cuelga de una pared mirando hacia f está pegado al bloque del lado contrario
BEHIND = {"north": "~ ~ ~1", "south": "~ ~ ~-1", "east": "~-1 ~ ~", "west": "~1 ~ ~"}

def generate_redstone():
    import itertools

    fn = os.path.join("data", NS, "function", "gen")
    write(
        os.path.join(fn, "red_load.mcfunction"),
        HEADER + "# Lo crafteado de cada componente desde el último segundo\n"
        + "".join(f"scoreboard objectives add sm.r.{i} minecraft.crafted:minecraft.{i}\n" for i in RED_ITEMS)
        + f"scoreboard players set #red_goal sm.calc {len(RED_ITEMS)}\n",
    )
    write(
        os.path.join(fn, "red_uninstall.mcfunction"),
        HEADER + "".join(f"scoreboard objectives remove sm.r.{i}\n" for i in RED_ITEMS),
    )
    write(
        os.path.join(fn, "red_discard.mcfunction"),
        HEADER + "# En creativo no suma\n" + "".join(f"scoreboard players reset @s sm.r.{i}\n" for i in RED_ITEMS),
    )
    write(
        os.path.join(fn, "red_tally.mcfunction"),
        HEADER + "# Interno: {id}. Suma lo crafteado de cada componente\n"
        + "".join(
            f"$execute if score @s sm.r.{i} matches 1.. run function {NS}:milestone/redstone_1000/add "
            f'{{id:$(id),k:"{i}"}}\n'
            for i in RED_ITEMS
        ),
    )
    write(
        os.path.join(fn, "red_sum.mcfunction"),
        HEADER + "# Interno: {id}. Total para el panel (cada componente cuenta hasta la meta)\n"
        + "scoreboard players set #s sm.calc 0\n"
        + "".join(
            f"$execute store result score #a sm.calc run data get storage {NS}:redstone p$(id).{i}\n"
            "scoreboard players operation #s sm.calc += #a sm.calc\n"
            for i in RED_ITEMS
        )
        + f"scoreboard players set #red_total sm.calc {RED_GOAL * len(RED_ITEMS)}\n",
    )

    rot = [HEADER + "# Interno: gira el bloque de esta posición. Falla si no se puede girar\n"]
    per_block = {}
    for block, prop, values, others, wall in ROTATE:
        lines = per_block.setdefault(block, [HEADER])
        keys = list(others)
        for combo in itertools.product(*(others[k] for k in keys)):
            rest = "".join(f",{k}={v}" for k, v in zip(keys, combo))
            for n, f in enumerate(values):
                # Lo que cuelga de una pared prueba las direcciones siguientes hasta una con bloque detrás
                steps = range(1, len(values)) if wall else [1]
                for k in steps:
                    nxt = values[(n + k) % len(values)]
                    hold = (f" unless block {BEHIND[nxt]} #minecraft:replaceable unless block {BEHIND[nxt]} #minecraft:air"
                            if wall else "")
                    lines.append(
                        f"execute if block ~ ~ ~ minecraft:{block}[{prop}={f}{rest}]{hold} run return run "
                        f'function {NS}:item/red_power/set {{b:"minecraft:{block}[{prop}={nxt}{rest}]"}}\n'
                    )
    for block, lines in per_block.items():
        rot.append(f"execute if block ~ ~ ~ minecraft:{block} run return run function {NS}:gen/red_rotate/{block}\n")
        lines.append("return fail\n")
        write(os.path.join(fn, "red_rotate", f"{block}.mcfunction"), "".join(lines))
    rot.append("return fail\n")
    write(os.path.join(fn, "red_rotate.mcfunction"), "".join(rot))
    print(f"redstone: {len(RED_ITEMS)} componentes, {len(per_block)} bloques que gira la llave")


# --- Hito 8: talar 100.000 troncos, y el Woodozer que tala el árbol entero
# Solo troncos y tallos de árbol: la madera (6 caras) y los pelados no salen en árboles naturales.
LOGS = """
oak_log spruce_log birch_log jungle_log acacia_log dark_oak_log mangrove_log
cherry_log pale_oak_log crimson_stem warped_stem
""".split()
# Lo que dice que es un árbol y no una construcción: hojas naturales, o la copa de los hongos del Nether
FOLIAGE = {"crimson_stem": "#secret_milestones:fungus_cap", "warped_stem": "#secret_milestones:fungus_cap"}
LEAVES = "#minecraft:leaves[persistent=false]"
# Los troncos de un árbol se tocan también en diagonal (ramas de acacia y jungla)
AROUND = sorted(
    [(x, y, z) for x in (-1, 0, 1) for y in (-1, 0, 1) for z in (-1, 0, 1) if (x, y, z) != (0, 0, 0)],
    key=lambda c: (-c[1], abs(c[0]) + abs(c[2])),
)
FACES = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]


def generate_logs():
    fn = os.path.join("data", NS, "function", "gen")
    write(
        os.path.join(fn, "log_load.mcfunction"),
        HEADER + "# Troncos talados y colocados de cada tipo, desde el último tick o segundo\n"
        + "".join(
            f"scoreboard objectives add sm.l.{t} minecraft.mined:minecraft.{t}\n"
            f"scoreboard objectives add sm.lp.{t} minecraft.used:minecraft.{t}\n"
            for t in LOGS
        ),
    )
    write(
        os.path.join(fn, "log_uninstall.mcfunction"),
        HEADER + "".join(f"scoreboard objectives remove sm.l.{t}\nscoreboard objectives remove sm.lp.{t}\n" for t in LOGS),
    )
    write(
        os.path.join(fn, "log_mined.mcfunction"),
        HEADER + "# Cada tick: junta lo talado de cada tipo en sm.lmined (y anota el tipo para el Woodozer)\n"
        + "".join(
            f'execute as @a[scores={{sm.l.{t}=1..}}] run function {NS}:milestone/log_100k/take {{k:"{t}",i:{i}}}\n'
            for i, t in enumerate(LOGS, 1)
        ),
    )
    write(
        os.path.join(fn, "log_placed.mcfunction"),
        HEADER + "# Cada segundo: lo colocado de cada tipo, solo para el panel\n"
        + "".join(
            f'execute as @a[scores={{sm.lp.{t}=1..}}] run function {NS}:milestone/log_100k/placed {{k:"{t}"}}\n'
            for t in LOGS
        ),
    )
    write(
        os.path.join(fn, "fell_start.mcfunction"),
        HEADER + "# Interno: en el hueco del tronco roto. #kind dice de qué tipo era\n"
        + "".join(
            f"execute if score #kind sm.calc matches {i} run return run function {NS}:gen/fell/{t}_around\n"
            for i, t in enumerate(LOGS, 1)
        ),
    )
    for t in LOGS:
        leaf = FOLIAGE.get(t, LEAVES)
        visit = [
            HEADER,
            f"# Interno: en un {t} del árbol. Lo marca y sigue por los que toca.\n",
            'summon minecraft:marker ~ ~ ~ {Tags:["sm.fell"]}\n',
            "scoreboard players add #fell sm.calc 1\n",
        ]
        for x, y, z in FACES:
            visit.append(
                f"execute if score #leafy sm.calc matches 0 if block ~{x or ''} ~{y or ''} ~{z or ''} {leaf} "
                "run scoreboard players set #leafy sm.calc 1\n"
            )
        visit.append(f"function {NS}:gen/fell/{t}_around\n")
        write(os.path.join(fn, "fell", f"{t}.mcfunction"), "".join(visit))
        around = [HEADER, f"# Interno: los 26 bloques alrededor, primero los de arriba\n"]
        for x, y, z in AROUND:
            around.append(
                f"execute if score #fell sm.calc < #fell_cap sm.calc positioned ~{x or ''} ~{y or ''} ~{z or ''} "
                f"if block ~ ~ ~ minecraft:{t} unless entity @e[type=minecraft:marker,tag=sm.fell,distance=..0.5] "
                f"run function {NS}:gen/fell/{t}\n"
            )
        write(os.path.join(fn, "fell", f"{t}_around.mcfunction"), "".join(around))
    print(f"troncos: {len(LOGS)} tipos")


# --- Hito 19: minar en las cuevas profundas, y la DeepMine Crown
# (bloque, meta, nombre en el panel, cómo se protege)
# Metas según cuánto sale de cada uno por chunk en deepslate (datos de 26.4): diamante ~29,
# hierro ~28 más las vetas, oro ~26, redstone ~41, lapislázuli ~17, cobre ~8 (casi todo está sobre Y=0).
#   zone: se puede poner y romper -> cupo por zona (#cap_<bloque> en load), como el stone
#   ore:  con Toque de seda no cuenta. La mena solo se consigue así, y al romperla sin él ya no
#         vuelve: cada mena natural cuenta una sola vez.
DEEP = [
    ("deepslate", 100000, "Deepslate", "zone"),
    ("tuff", 25000, "Tuff", "zone"),
    ("deepslate_diamond_ore", 3500, "Diamante", "ore"),
    ("deepslate_redstone_ore", 5000, "Redstone", "ore"),
    ("deepslate_gold_ore", 3000, "Oro", "ore"),
    ("deepslate_iron_ore", 3000, "Hierro", "ore"),
    ("deepslate_copper_ore", 1000, "Cobre", "ore"),
    ("deepslate_lapis_ore", 2000, "Lapislázuli", "ore"),
]


def generate_deep():
    fn = os.path.join("data", NS, "function", "gen")
    zone = [b for b, _, _, k in DEEP if k == "zone"]
    write(
        os.path.join(fn, "deep_load.mcfunction"),
        HEADER + "# Lo minado de cada bloque desde el último tick, y lo colocado (los que tienen cupo)\n"
        + "".join(f"scoreboard objectives add sm.dp.{b} minecraft.mined:minecraft.{b}\n" for b, *_ in DEEP)
        + "".join(f"scoreboard objectives add sm.du.{b} minecraft.used:minecraft.{b}\n" for b in zone)
        + f"scoreboard players set #deep_goal sm.calc {len(DEEP)}\n",
    )
    write(
        os.path.join(fn, "deep_uninstall.mcfunction"),
        HEADER
        + "".join(f"scoreboard objectives remove sm.dp.{b}\n" for b, *_ in DEEP)
        + "".join(f"scoreboard objectives remove sm.du.{b}\n" for b in zone),
    )
    write(
        os.path.join(fn, "deep_mined.mcfunction"),
        HEADER + "# Cada tick: lo minado de cada bloque\n"
        + "".join(
            f'execute as @a[scores={{sm.dp.{b}=1..}}] run function {NS}:milestone/deep_mine/{k} {{k:"{b}",g:{g}}}\n'
            for b, g, _, k in DEEP
        ),
    )
    write(
        os.path.join(fn, "deep_placed.mcfunction"),
        HEADER + "# Cada segundo: lo colocado, solo para el panel\n"
        + "".join(
            f'execute as @a[scores={{sm.du.{b}=1..}}] run function {NS}:milestone/deep_mine/placed {{k:"{b}"}}\n'
            for b in zone
        ),
    )
    prog = [HEADER, "# Interno: {id}. Fila del panel\n",
            f"$execute store result storage {NS}:tmp row.done int 1 run data get storage {NS}:deep p$(id).done\n"]
    for b, *_ in DEEP:
        prog.append(f"$execute store result storage {NS}:tmp row.{b} int 1 run data get storage {NS}:deep p$(id).{b}\n")
    for b in zone:
        prog.append(f"$execute store result storage {NS}:tmp row.p_{b} int 1 run data get storage {NS}:deep p$(id).placed_{b}\n")
        prog.append(f"$execute store result storage {NS}:tmp row.o_{b} int 1 run data get storage {NS}:deep p$(id).over_{b}\n")
    prog.append(f"function {NS}:gen/deep_progress_text with storage {NS}:tmp row\n")
    write(os.path.join(fn, "deep_progress.mcfunction"), "".join(prog))

    rows = [DEEP[:2]] + [DEEP[i:i + 3] for i in range(2, len(DEEP), 3)]
    extra = [
        '{text:"\\n' + "  ·  ".join(f"{name} $({b})/{g}" for b, g, name, _ in row) + '",color:"gray"}'
        for row in rows
    ]
    extra.append(
        '{text:"\\nColocados: ' + "  ·  ".join(f"{b} $(p_{b})" for b in zone)
        + "  ·  Fuera de cupo: " + "  ·  ".join(f"{b} $(o_{b})" for b in zone) + '",color:"red"}'
    )
    write(
        os.path.join(fn, "deep_progress_text.mcfunction"),
        HEADER + "# Interno: lo que dejó gen/deep_progress en tmp row\n"
        + f'$data modify storage {NS}:tmp line set value {{text:"  $(done)/{len(DEEP)} bloques",color:"dark_aqua",extra:[{",".join(extra)}]}}\n',
    )
    print(f"cuevas profundas: {len(DEEP)} bloques")


# --- Hito 6: excavar 250.000 bloques blandos, y la Terra Magnet que atrae lo que excava
SOIL = """
dirt grass_block coarse_dirt podzol mycelium rooted_dirt dirt_path sand red_sand gravel clay
snow snow_block soul_sand soul_soil mud muddy_mangrove_roots
""".split()
# Lo que atrae la Terra Magnet: los mismos bloques, y lo que sueltan sin Toque de seda
SOIL_DROPS = ["flint", "clay_ball", "snowball"]


def generate_soil():
    fn = os.path.join("data", NS, "function", "gen")
    write(
        os.path.join(fn, "soil_load.mcfunction"),
        HEADER + "# Bloques blandos excavados y colocados de cada tipo, desde el último tick o segundo\n"
        + "".join(
            f"scoreboard objectives add sm.s.{b} minecraft.mined:minecraft.{b}\n"
            f"scoreboard objectives add sm.sp.{b} minecraft.used:minecraft.{b}\n"
            for b in SOIL
        ),
    )
    write(
        os.path.join(fn, "soil_uninstall.mcfunction"),
        HEADER + "".join(f"scoreboard objectives remove sm.s.{b}\nscoreboard objectives remove sm.sp.{b}\n" for b in SOIL),
    )
    write(
        os.path.join(fn, "soil_mined.mcfunction"),
        HEADER + "# Cada tick: junta lo excavado de cada tipo en sm.smined\n"
        + "".join(
            f'execute as @a[scores={{sm.s.{b}=1..}}] run function {NS}:milestone/soil_250k/take {{k:"{b}"}}\n'
            for b in SOIL
        ),
    )
    write(
        os.path.join(fn, "soil_placed.mcfunction"),
        HEADER + "# Cada segundo: lo colocado de cada tipo, solo para el panel\n"
        + "".join(
            f'execute as @a[scores={{sm.sp.{b}=1..}}] run function {NS}:milestone/soil_250k/placed {{k:"{b}"}}\n'
            for b in SOIL
        ),
    )
    write(
        os.path.join("data", NS, "tags", "item", "soil.json"),
        json.dumps({"values": [f"minecraft:{i}" for i in SOIL + SOIL_DROPS]}, indent=2) + "\n",
    )
    print(f"bloques blandos: {len(SOIL)} tipos")


# --- Hito 10: las piedras que cuentan además de la stone (que va aparte, en sm.mined). Son las naturales que el pico
# rompe al instante con Eficiencia V y Prisa II (dureza de hasta 1.63). Sin menas, deepslate, infestadas ni crafteadas.
# Ojo: lo minado antes de la versión que las agregó se sumó una sola vez (stone_1m/old). Un bloque que se agregue
# después cuenta desde que se agrega.
STONES = """
granite diorite andesite tuff calcite dripstone_block sulfur cinnabar smooth_basalt amethyst_block
sandstone red_sandstone terracotta white_terracotta light_gray_terracotta brown_terracotta red_terracotta
orange_terracotta yellow_terracotta
netherrack basalt blackstone magma_block crimson_nylium warped_nylium
""".split()


def generate_stone():
    fn = os.path.join("data", NS, "function", "gen")
    write(
        os.path.join(fn, "stone_load.mcfunction"),
        HEADER + "# Piedras minadas y colocadas de cada tipo (además de la stone), desde el último tick o segundo\n"
        + "".join(
            f"scoreboard objectives add sm.q.{b} minecraft.mined:minecraft.{b}\n"
            f"scoreboard objectives add sm.qp.{b} minecraft.used:minecraft.{b}\n"
            for b in STONES
        ),
    )
    write(
        os.path.join(fn, "stone_uninstall.mcfunction"),
        HEADER + "".join(f"scoreboard objectives remove sm.q.{b}\nscoreboard objectives remove sm.qp.{b}\n" for b in STONES),
    )
    write(
        os.path.join(fn, "stone_mined.mcfunction"),
        HEADER + "# Cada tick: junta lo minado de cada tipo en sm.mined, con la stone.\n"
        "# Solo para quien ya recibió lo de antes (sm.old = 1): si no, se sumaría dos veces.\n"
        + "".join(
            f'execute as @a[scores={{sm.old=1,sm.q.{b}=1..}}] run function {NS}:milestone/stone_1m/take {{k:"{b}"}}\n'
            for b in STONES
        ),
    )
    write(
        os.path.join(fn, "stone_placed.mcfunction"),
        HEADER + "# Cada segundo: junta lo colocado de cada tipo en sm.placed, solo para el panel\n"
        + "".join(
            f'execute as @a[scores={{sm.qp.{b}=1..}}] run function {NS}:milestone/stone_1m/take_placed {{k:"{b}"}}\n'
            for b in STONES
        ),
    )
    write(
        os.path.join(fn, "stone_old.mcfunction"),
        HEADER + "# Interno: suma en #sum lo que @s minó de cada tipo en toda la partida (sus estadísticas de Minecraft).\n"
        "# Lo pendiente de este tick ya está en la estadística: se borra para no sumarlo dos veces.\n"
        + "".join(
            f"scoreboard players reset @s sm.q.{b}\n"
            f'function {NS}:milestone/stone_1m/old_block {{k:"{b}"}}\n'
            for b in STONES
        ),
    )
    print(f"piedras: stone y {len(STONES)} tipos más")


# Hito 14 (Dash Shadow): el empuje del dash. item/dash_shadow/try deja en sm.dgo la dirección
# (código (f+1)*3 + s + 2: f adelante +1 / atrás -1, s izquierda +1 / derecha -1) y en sm.dpb
# el tramo de la cámara (pitch de -90 a 90 de a DASH_STEP grados). Para cada par hay una entrada
# del encantamiento con el vector ya calculado en coordenadas locales (como ^ ^ ^: x izquierda,
# y arriba, z adelante), así el dash va en horizontal mire donde mire, más un poco hacia arriba.
DASH_SPEED = 0.9  # empuje horizontal (bloques por tick)
DASH_LIFT = 0.25  # empuje hacia arriba
DASH_STEP = 10  # grados por tramo: si lo cambias, cambia también el /= #10 de item/dash_shadow/try


def generate_dash():
    import math

    entries = []
    for f in (-1, 0, 1):
        for s in (-1, 0, 1):
            if f == 0 and s == 0:
                continue
            code = (f + 1) * 3 + s + 2
            n = math.hypot(f, s)
            for b in range(180 // DASH_STEP):
                p = math.radians(-90 + DASH_STEP * b + DASH_STEP / 2)
                # horizontal hacia adelante = cos(p)*adelante + sin(p)*arriba; vertical = cos(p)*arriba - sin(p)*adelante
                x = DASH_SPEED * s / n
                y = DASH_SPEED * f / n * math.sin(p) + DASH_LIFT * math.cos(p)
                z = DASH_SPEED * f / n * math.cos(p) - DASH_LIFT * math.sin(p)
                mag = math.sqrt(x * x + y * y + z * z)
                entries.append(
                    {
                        "effect": {
                            "type": "minecraft:all_of",
                            "effects": [
                                {
                                    "type": "minecraft:apply_impulse",
                                    "direction": [round(x / mag, 4), round(y / mag, 4), round(z / mag, 4)],
                                    "coordinate_scale": [1.0, 1.0, 1.0],
                                    "magnitude": round(mag, 4),
                                },
                                {"type": "minecraft:run_function", "function": f"{NS}:item/dash_shadow/done"},
                            ],
                        },
                        "requirements": {
                            "type": "minecraft:entity_scores",
                            "entity": "this",
                            "scores": {"sm.dgo": code, "sm.dpb": b},
                        },
                    }
                )
    enchantment = {
        "description": {"text": "Dash"},
        "supported_items": "minecraft:netherite_leggings",
        "weight": 1,
        "max_level": 1,
        "min_cost": {"base": 1, "per_level_above_first": 0},
        "max_cost": {"base": 1, "per_level_above_first": 0},
        "anvil_cost": 8,
        "slots": ["legs"],
        "effects": {"minecraft:tick": entries},
    }
    write(os.path.join("data", NS, "enchantment", "dash.json"), json.dumps(enchantment, indent=2) + "\n")
    print(f"dash: {len(entries)} direcciones")


# Hito 17 (Aegis Heart): daño recibido antes de la armadura (damage.dealt de entity_hurt_player).
# Ninguna estadística guarda ese daño, así que cada tipo tiene un advancement con un criterio por
# tramo de daño, y gen/hurt_<k> suma el valor del tramo que se cumplió. Todo va en décimas de vida
# (1 corazón = 20). Tramos: de 0,5 en 0,5 hasta 40 de vida (exacto para el daño vanilla, que va
# de a medio punto), de 5 en 5 hasta 100 (cuenta el medio del tramo), y 100 o más cuenta 100.
# Los atacantes válidos son los mobs (sin jugadores): así no cuentan PvP, TNT, camas ni end crystals.
HURT_EXTRA = ["creaking", "giant", "illusioner"]  # atacan pero no están en MOBS (no se matan con arco)
BOSSES = ["wither", "ender_dragon", "warden", "elder_guardian"]
NOT = lambda tag: {"id": f"#minecraft:{tag}", "expected": False}  # noqa: E731
IS = lambda tag: {"id": f"#minecraft:{tag}", "expected": True}  # noqa: E731
MOB = {"entity_type": f"#{NS}:attackers"}
HURT = {
    # k: (qué cuenta, condiciones del daño)
    "mel": ("golpes", {"type": {"tags": [NOT("is_projectile"), NOT("is_explosion"), NOT("is_fire")]}, "source_entity": MOB}),
    "pro": ("proyectiles", {"type": {"tags": [IS("is_projectile")]}, "source_entity": MOB}),
    "exp": ("explosiones", {"type": {"tags": [IS("is_explosion")]}, "source_entity": MOB}),
    "fir": ("fuego y lava", {"type": {"tags": [IS("is_fire")]}}),
    "bos": ("jefes", {"source_entity": {"entity_type": f"#{NS}:bosses"}}),
}


def hurt_buckets():
    """(min, max, valor en décimas) de cada tramo, en puntos de vida."""
    out = [(i * 0.5, i * 0.5 + 0.4999, max(2, i * 5)) for i in range(80)]
    out += [(40 + i * 5, 40 + i * 5 + 4.9999, 400 + i * 50 + 25) for i in range(12)]
    out.append((100, 100000, 1000))
    return out


def generate_hurt():
    fn = os.path.join("data", NS, "function", "gen")
    buckets = hurt_buckets()
    for k, (label, cond) in HURT.items():
        criteria = {}
        lines = [HEADER, f"# Interno: @s recibió daño de {label}. Cuánto (#hp, en décimas de vida) según el tramo que se cumplió.\n"]
        lines.append("scoreboard players set #hp sm.calc 0\n")
        for i, (lo, hi, v) in enumerate(buckets):
            damage = {"dealt": {"min": lo, "max": hi}, "blocked": False}
            damage.update(json.loads(json.dumps(cond)))
            criteria[f"b{i}"] = {"trigger": "minecraft:entity_hurt_player", "conditions": {"damage": damage}}
            lines.append(
                f"execute if entity @s[advancements={{{NS}:hurt_{k}={{b{i}=true}}}}] run scoreboard players set #hp sm.calc {v}\n"
            )
        lines.append(f"advancement revoke @s only {NS}:hurt_{k}\n")
        lines.append(f'execute if score #hp sm.calc matches 1.. run function {NS}:milestone/hurt/add {{k:"{k}"}}\n')
        advancement = {
            "criteria": criteria,
            "requirements": [list(criteria)],
            "rewards": {"function": f"{NS}:gen/hurt_{k}"},
        }
        write(os.path.join("data", NS, "advancement", f"hurt_{k}.json"), json.dumps(advancement, indent=2) + "\n")
        write(os.path.join(fn, f"hurt_{k}.mcfunction"), "".join(lines))
    # Atacantes: los mobs del hito del arco más los que faltan.
    values = [f"minecraft:{m}" for m in sorted(set(MOBS + HURT_EXTRA))]
    tags = os.path.join("data", NS, "tags", "entity_type")
    write(os.path.join(tags, "attackers.json"), json.dumps({"values": values}, indent=2) + "\n")
    write(os.path.join(tags, "bosses.json"), json.dumps({"values": [f"minecraft:{m}" for m in BOSSES]}, indent=2) + "\n")
    print(f"daño: {len(HURT)} tipos, {len(buckets)} tramos, {len(values)} atacantes")


# Hito 12 (Thorfinn Harvest): cosechar cultivos maduros, y la cadena del boomerang.
# Cultivos: (bloque, producto, mínimo de producto si está maduro, edad madura, semilla, meta, nombre).
# Para saber si estaba maduro se mira lo que soltó en ese tick: el trigo y la remolacha solo sueltan su
# producto maduros; la zanahoria, la papa y la verruga sueltan 1 verdes y 2 o más maduras.
CROPS = [
    ("wheat", "wheat", 1, 7, "wheat_seeds", 10000, "Trigo"),
    ("carrots", "carrot", 2, 7, "carrot", 10000, "Zanahoria"),
    ("potatoes", "potato", 2, 7, "potato", 10000, "Papa"),
    ("beetroots", "beetroot", 1, 3, "beetroot_seeds", 10000, "Remolacha"),
    ("nether_wart", "nether_wart", 2, 3, "nether_wart", 10000, "Verruga"),
]
# Frutos: solo cuentan (y el boomerang solo corta) los que crecieron de su tallo. Los colocados se anotan
# por posición (advancement fruit_place): romper la decoración no cuenta, y ponerla no resta.
# (bloque, meta, nombre, lo que suelta, tallo, tallo con fruto)
FRUITS = [
    ("melon", 5000, "Melón", ["melon_slice", "melon"], "melon_stem", "attached_melon_stem"),
    ("pumpkin", 5000, "Calabaza", ["pumpkin"], "pumpkin_stem", "attached_pumpkin_stem"),
]
# Dónde se puede hacer clic para lanzar el boomerang. La cadena solo pasa por lo que está maduro
# (gen/harvest_ripe): los cultivos en su última edad, y los melones y calabazas con el tallo que los mira (y ese
# tallo). Los verdes, los tallos sin fruto y la decoración (un fruto sin su tallo) cortan la cadena.
CLICK = [c[0] for c in CROPS] + [s for f in FRUITS for s in f[4:6]] + [f[0] for f in FRUITS]
# Lado del fruto -> dónde está su tallo y hacia dónde mira (offset x, z del tallo, facing del tallo)
SIDES = [((1, 0), "west"), ((-1, 0), "east"), ((0, 1), "north"), ((0, -1), "south")]


def generate_harvest():
    fn = os.path.join("data", NS, "function", "gen")
    allk = [c[0] for c in CROPS] + [f[0] for f in FRUITS]
    write(
        os.path.join(fn, "harvest_load.mcfunction"),
        HEADER + "# Lo cosechado de cada cultivo desde el último tick\n"
        + "".join(f"scoreboard objectives add sm.hv.{k} minecraft.mined:minecraft.{k}\n" for k in allk)
        + f"scoreboard players set #harvest_goal sm.calc {len(allk)}\n",
    )
    write(
        os.path.join(fn, "harvest_uninstall.mcfunction"),
        HEADER + "".join(f"scoreboard objectives remove sm.hv.{k}\n" for k in allk),
    )
    lines = [HEADER, "# Cada tick: lo cosechado de cada cultivo (solo cuenta si estaba maduro) y los frutos\n"]
    for b, p, mn, _, _, g, _ in CROPS:
        lines.append(
            f'execute as @a[scores={{sm.hv.{b}=1..}}] run function {NS}:milestone/harvest/crop {{k:"{b}",p:"minecraft:{p}",min:{mn},g:{g}}}\n')
    for b, g, _, _, s, a in FRUITS:
        lines.append(
            f'execute as @a[scores={{sm.hv.{b}=1..}}] run function {NS}:milestone/harvest/fruit {{k:"{b}",g:{g},s:"{s}",a:"{a}"}}\n')
    write(os.path.join(fn, "harvest_mined.mcfunction"), "".join(lines))

    prog = [HEADER, "# Interno: {id}. Fila del panel\n",
            f"$execute store result storage {NS}:tmp row.done int 1 run data get storage {NS}:harvest p$(id).done\n"]
    for k in allk:
        prog.append(f"$execute store result score #v sm.calc run data get storage {NS}:harvest p$(id).{k}\n")
        prog.append("execute if score #v sm.calc matches ..-1 run scoreboard players set #v sm.calc 0\n")
        prog.append(f"execute store result storage {NS}:tmp row.{k} int 1 run scoreboard players get #v sm.calc\n")
    prog.append(f"function {NS}:gen/harvest_progress_text with storage {NS}:tmp row\n")
    write(os.path.join(fn, "harvest_progress.mcfunction"), "".join(prog))
    named = [(c[0], c[5], c[6]) for c in CROPS] + [f[:3] for f in FRUITS]
    rows = [named[i:i + 4] for i in range(0, len(named), 4)]
    extra = ['{text:"\\n' + "  ·  ".join(f"{n} $({k})/{g}" for k, g, n in row) + '",color:"gray"}' for row in rows]
    write(
        os.path.join(fn, "harvest_progress_text.mcfunction"),
        HEADER + "# Interno: lo que dejó gen/harvest_progress en tmp row\n"
        + f'$data modify storage {NS}:tmp line set value {{text:"  $(done)/{len(allk)} cultivos",color:"gold",extra:[{",".join(extra)}]}}\n',
    )

    # Thorfinn Harvest: lo que corta en cada bloque de la cadena (solo lo maduro) y hacia dónde sigue
    cut = [HEADER, "# Interno: como un marker de la cadena, en su bloque. Corta si está maduro y replanta.\n"]
    for b, _, _, age, seed, _, _ in CROPS:
        cut.append(
            f'execute if block ~ ~ ~ minecraft:{b}[age={age}] run return run function {NS}:item/thorfinn/crop {{b:"{b}",s:"{seed}"}}\n')
    # Un fruto solo se corta si su tallo lo está mirando: cuando se hizo clic en él, o desde el tallo.
    # Así la decoración no se toca.
    for b, _, _, _, _, a in FRUITS:
        for (dx, dz), facing in SIDES:
            cut.append(
                f"execute if block ~ ~ ~ minecraft:{b} if block ~{dx or ''} ~ ~{dz or ''} minecraft:{a}[facing={facing}]"
                f" run return run function {NS}:item/thorfinn/fruit\n")
        for (dx, dz), facing in SIDES:
            cut.append(
                f"execute if block ~ ~ ~ minecraft:{a}[facing={facing}] positioned ~{-dx or ''} ~ ~{-dz or ''}"
                f" if block ~ ~ ~ minecraft:{b} run return run function {NS}:item/thorfinn/fruit\n")
    write(os.path.join(fn, "harvest_cut.mcfunction"), "".join(cut))
    # Lo maduro: lo mismo que corta harvest_cut
    ripe = [HEADER, "# Interno: 1 si el bloque de aquí está maduro (lo cortaría gen/harvest_cut)\n"]
    for b, _, _, age, _, _, _ in CROPS:
        ripe.append(f"execute if block ~ ~ ~ minecraft:{b}[age={age}] run return 1\n")
    for b, _, _, _, _, a in FRUITS:
        for (dx, dz), facing in SIDES:
            ripe.append(f"execute if block ~ ~ ~ minecraft:{b} if block ~{dx or ''} ~ ~{dz or ''} minecraft:{a}[facing={facing}] run return 1\n")
            ripe.append(f"execute if block ~ ~ ~ minecraft:{a}[facing={facing}] if block ~{-dx or ''} ~ ~{-dz or ''} minecraft:{b} run return 1\n")
    ripe.append("return fail\n")
    write(os.path.join(fn, "harvest_ripe.mcfunction"), "".join(ripe))
    spread = [HEADER, "# Interno: como un marker de la cadena. Sigue a los 26 bloques de alrededor que estén maduros.\n"]
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            for dz in (-1, 0, 1):
                if dx == dy == dz == 0:
                    continue
                spread.append(
                    f"execute positioned ~{dx or ''} ~{dy or ''} ~{dz or ''} if block ~ ~ ~ #{NS}:harvest_click"
                    f" unless entity @e[type=minecraft:marker,tag=sm.hx,distance=..0.5] if function {NS}:gen/harvest_ripe"
                    f" summon minecraft:marker run function {NS}:item/thorfinn/new\n")
    write(os.path.join(fn, "harvest_spread.mcfunction"), "".join(spread))
    write(
        os.path.join("data", NS, "tags", "block", "harvest_click.json"),
        json.dumps({"values": [f"minecraft:{b}" for b in CLICK]}, indent=2) + "\n",
    )
    write(
        os.path.join("data", NS, "tags", "block", "harvest_fruit.json"),
        json.dumps({"values": [f"minecraft:{f[0]}" for f in FRUITS]}, indent=2) + "\n",
    )
    # Hito: lo que suelta cada fruto (para encontrar dónde estaba) y si su tallo está al lado
    for b, _, _, drops, _, _ in FRUITS:
        write(os.path.join("data", NS, "tags", "item", f"harvest_{b}.json"),
              json.dumps({"values": [f"minecraft:{d}" for d in drops]}, indent=2) + "\n")
    stem = [HEADER, "# Interno: {s, a}. En el hueco de un fruto roto: #st = 1 si al lado está su tallo\n",
            "# (crecido, o todavía mirándolo). Así solo cuentan los que crecieron, no la decoración.\n",
            "scoreboard players set #st sm.calc 0\n"]
    for (dx, dz), facing in SIDES:
        off = f"~{dx or ''} ~ ~{dz or ''}"
        stem.append(f"$execute if block {off} minecraft:$(s)[age=7] run scoreboard players set #st sm.calc 1\n")
        stem.append(f"$execute if block {off} minecraft:$(a)[facing={facing}] run scoreboard players set #st sm.calc 1\n")
    write(os.path.join(fn, "harvest_stem.mcfunction"), "".join(stem))
    print(f"cosecha: {len(CROPS)} cultivos y {len(FRUITS)} frutos")


# --- Hito 15: comer 500 de cada comida, y el Eternal Feast que no se acaba
# Cuenta minecraft.used (se suma al terminar de comer). La torta no es un ítem que se use: va por la
# estadística eat_cake_slice (cada porción). Sin la manzana de oro encantada: no se craftea, solo sale
# en cofres, y 500 sería casi imposible.
FOODS = """
apple baked_potato beef beetroot beetroot_soup bread carrot chicken chorus_fruit cod
cooked_beef cooked_chicken cooked_cod cooked_mutton cooked_porkchop cooked_rabbit cooked_salmon cookie
dried_kelp glow_berries golden_apple golden_carrot honey_bottle melon_slice mushroom_stew mutton
poisonous_potato porkchop potato pufferfish pumpkin_pie rabbit rabbit_stew rotten_flesh salmon
spider_eye suspicious_stew sweet_berries tropical_fish
""".split()
FOOD_GOAL = 500
FOOD_STATS = {f: f"minecraft.used:minecraft.{f}" for f in FOODS} | {"cake": "minecraft.custom:minecraft.eat_cake_slice"}

# El ítem: un estofado de conejo que no se gasta. Al comerlo el juego lo cambia por su use_remainder, que es
# una copia marcada con refill:1b; al tick siguiente gen/feast_refill la cambia por el completo (con su
# use_remainder otra vez). Si lo cambias, cambia también su item en milestone/registry.
FEAST_BASE = "minecraft:rabbit_stew"
FEAST_COLOR = "#FFA94D"
FEAST_COOLDOWN = 15  # segundos entre usos
# Los efectos negativos (categoría harmful de vanilla) que quita al comerlo
FEAST_CLEAR = """
slowness mining_fatigue instant_damage nausea blindness hunger weakness poison wither levitation
unluck darkness infested oozing weaving wind_charged
""".split()


def feast_components(refill):
    clear = ",".join(f'"minecraft:{e}"' for e in FEAST_CLEAR)
    data = '{secret_milestones:"eternal_feast",refill:1b}' if refill else '{secret_milestones:"eternal_feast"}'
    return [
        ("minecraft:custom_name", f'{{text:"Eternal Feast",color:"{FEAST_COLOR}",italic:false}}'),
        ("minecraft:lore", '[{text:"Servido a quien probó cada sabor del mundo.",color:"gray",italic:true},{text:"Ni el hambre de mil inviernos podría vaciarlo.",color:"gray",italic:true}]'),
        ("minecraft:enchantment_glint_override", "true"),
        ("minecraft:food", "{nutrition:20,saturation:20.0f,can_always_eat:true}"),
        ("minecraft:consumable", '{consume_seconds:1.6f,animation:"eat",sound:"minecraft:entity.generic.eat",'
                                 f'has_consume_particles:true,on_consume_effects:[{{type:"minecraft:remove_effects",effects:[{clear}]}}]}}'),
        ("minecraft:use_cooldown", f'{{seconds:{FEAST_COOLDOWN}.0f,cooldown_group:"{NS}:eternal_feast"}}'),
        ("minecraft:custom_data", data),
    ]


def feast_item():
    """El ítem completo, como en /give: [componente=valor,...] y su copia de use_remainder."""
    copy = ",".join(f'"{k}":{v}' for k, v in feast_components(True))
    comps = feast_components(False) + [("minecraft:use_remainder", f'{{id:"{FEAST_BASE}",count:1,components:{{{copy}}}}}')]
    return FEAST_BASE + "[" + ",".join(f"{k}={v}" for k, v in comps) + "]"


def generate_food():
    fn = os.path.join("data", NS, "function", "gen")
    keys = list(FOOD_STATS)
    write(
        os.path.join(fn, "feast_load.mcfunction"),
        HEADER + "# Lo comido de cada comida desde el último segundo\n"
        + "".join(f"scoreboard objectives add sm.f.{k} {st}\n" for k, st in FOOD_STATS.items())
        + f"scoreboard players set #food_goal sm.calc {len(keys)}\n",
    )
    write(
        os.path.join(fn, "feast_uninstall.mcfunction"),
        HEADER + "".join(f"scoreboard objectives remove sm.f.{k}\n" for k in keys),
    )
    write(
        os.path.join(fn, "feast_discard.mcfunction"),
        HEADER + "# En creativo no suma\n" + "".join(f"scoreboard players reset @s sm.f.{k}\n" for k in keys),
    )
    write(
        os.path.join(fn, "feast_tally.mcfunction"),
        HEADER + "# Interno: {id}. Suma lo comido de cada comida\n"
        + "".join(
            f"$execute if score @s sm.f.{k} matches 1.. run function {NS}:milestone/feast_500/add "
            f'{{id:$(id),k:"{k}"}}\n'
            for k in keys
        ),
    )
    write(
        os.path.join(fn, "feast_sum.mcfunction"),
        HEADER + "# Interno: {id}. Total para el panel (cada comida cuenta hasta la meta)\n"
        + "scoreboard players set #s sm.calc 0\n"
        + "".join(
            f"$execute store result score #a sm.calc run data get storage {NS}:feast p$(id).{k}\n"
            "scoreboard players operation #s sm.calc += #a sm.calc\n"
            for k in keys
        )
        + f"scoreboard players set #food_total sm.calc {FOOD_GOAL * len(keys)}\n",
    )
    item = feast_item()
    write(
        os.path.join(fn, "feast_give.mcfunction"),
        HEADER + "# Interno: da el Eternal Feast a @s (lo usa reward/eternal_feast)\n" + f"give @s {item} 1\n",
    )
    mark = f'{FEAST_BASE}[minecraft:custom_data~{{secret_milestones:"eternal_feast",refill:1b}}]'
    base = FEAST_BASE.split(":")[1]
    write(
        os.path.join(fn, "feast_refill.mcfunction"),
        HEADER + "# Interno: cada tick, para quien tiene en una mano la copia que dejó al comerlo.\n"
        + "# Vuelve a poner el Eternal Feast completo, y lo comido con él no suma para el hito.\n"
        + f"function {NS}:item/eternal_feast/eaten\n"
        + "scoreboard players set @s sm.fsync 20\n"
        + (f"scoreboard players remove @s[scores={{sm.f.{base}=1..}}] sm.f.{base} 1\n" if base in FOOD_STATS else "")
        + f"execute if items entity @s weapon.mainhand {mark} run item replace entity @s weapon.mainhand with {item}\n"
        + f"execute if items entity @s weapon.offhand {mark} run item replace entity @s weapon.offhand with {item}\n",
    )
    print(f"banquete: {len(keys)} comidas")


# --- Hito 21: explorar todos los biomas y estructuras de las tres dimensiones, y la Fruta Interdimensional
# Una vez por segundo se mira dónde está cada jugador (gen/explore_scan): el bioma con execute if biome y las
# estructuras con un predicate location_check, que cuenta estar DENTRO de una pieza de la estructura (no cerca).
# Listas de 26.4 (data/minecraft/worldgen/ del jar). No entra the_void: solo sale en mundos planos.
# Las variantes de una misma estructura cuentan como una: (clave, [estructuras], nombre).
# Categorías: (clave en storage explore p<id>.<c>, dimensión, nombre para el panel y StatsCraft)
EXPLORE_BIOMES = {
    "ob": """
badlands bamboo_jungle beach birch_forest cherry_grove cold_ocean dappled_forest dark_forest deep_cold_ocean
deep_dark deep_frozen_ocean deep_lukewarm_ocean deep_ocean desert dripstone_caves eroded_badlands flower_forest
forest frozen_ocean frozen_peaks frozen_river grove ice_caves ice_spikes jagged_peaks jungle lukewarm_ocean
lush_caves mangrove_swamp meadow mushroom_fields ocean old_growth_birch_forest old_growth_pine_taiga
old_growth_spruce_taiga pale_garden plains river savanna savanna_plateau snowy_beach snowy_plains snowy_slopes
snowy_taiga sparse_jungle stony_peaks stony_shore sulfur_caves sunflower_plains swamp taiga warm_ocean
windswept_forest windswept_gravelly_hills windswept_hills windswept_savanna wooded_badlands
""".split(),
    "nb": "basalt_deltas crimson_forest nether_wastes soul_sand_valley warped_forest".split(),
    "eb": "end_barrens end_highlands end_midlands small_end_islands the_end".split(),
}
CAMPS = """
bamboo_jungle birch_forest cherry_grove dappled_forest flower_forest forest meadow old_growth_birch_forest
old_growth_pine_taiga old_growth_spruce_taiga pale_garden savanna snowy_taiga sparse_jungle swamp taiga
windswept_forest wooded_badlands
""".split()
EXPLORE_STRUCTURES = {
    "os": [
        ("abandoned_camp", [f"abandoned_camp_{b}" for b in CAMPS]),
        ("ancient_city", ["ancient_city"]),
        ("buried_treasure", ["buried_treasure"]),
        ("desert_pyramid", ["desert_pyramid"]),
        ("igloo", ["igloo"]),
        ("jungle_pyramid", ["jungle_pyramid"]),
        ("mansion", ["mansion"]),
        ("mineshaft", ["mineshaft", "mineshaft_mesa"]),
        ("monument", ["monument"]),
        ("ocean_ruin_cold", ["ocean_ruin_cold"]),
        ("ocean_ruin_warm", ["ocean_ruin_warm"]),
        ("pillager_outpost", ["pillager_outpost"]),
        ("ruined_portal", ["ruined_portal", "ruined_portal_desert", "ruined_portal_jungle", "ruined_portal_mountain",
                           "ruined_portal_ocean", "ruined_portal_swamp"]),
        ("shipwreck", ["shipwreck", "shipwreck_beached"]),
        ("stronghold", ["stronghold"]),
        ("swamp_hut", ["swamp_hut"]),
        ("trail_ruins", ["trail_ruins"]),
        ("trial_chambers", ["trial_chambers"]),
        ("village_desert", ["village_desert"]),
        ("village_plains", ["village_plains"]),
        ("village_savanna", ["village_savanna"]),
        ("village_snowy", ["village_snowy"]),
        ("village_taiga", ["village_taiga"]),
    ],
    "ns": [
        ("bastion_remnant", ["bastion_remnant"]),
        ("fortress", ["fortress"]),
        ("nether_fossil", ["nether_fossil"]),
        ("ruined_portal_nether", ["ruined_portal_nether"]),
    ],
    "es": [("end_city", ["end_city"])],
}
EXPLORE_DIMS = [("overworld", "ob", "os"), ("the_nether", "nb", "ns"), ("the_end", "eb", "es")]
EXPLORE_NAMES = {"ob": "Biomas del Overworld", "nb": "Biomas del Nether", "eb": "Biomas del End",
                 "os": "Estructuras del Overworld", "ns": "Estructuras del Nether", "es": "Estructuras del End"}

# Nombres de las estructuras para la lista de lo que falta (los biomas usan la traducción del juego)
STRUCTURE_NAMES = {
    "abandoned_camp": "Campamento abandonado", "ancient_city": "Ciudad antigua", "buried_treasure": "Tesoro enterrado",
    "desert_pyramid": "Pirámide del desierto", "igloo": "Iglú", "jungle_pyramid": "Templo de la jungla",
    "mansion": "Mansión del bosque", "mineshaft": "Mina abandonada", "monument": "Monumento oceánico",
    "ocean_ruin_cold": "Ruina oceánica fría", "ocean_ruin_warm": "Ruina oceánica cálida",
    "pillager_outpost": "Puesto de saqueadores", "ruined_portal": "Portal en ruinas", "shipwreck": "Naufragio",
    "stronghold": "Fortaleza del portal del End", "swamp_hut": "Cabaña del pantano", "trail_ruins": "Ruinas del sendero",
    "trial_chambers": "Cámaras de desafío", "village_desert": "Aldea de desierto", "village_plains": "Aldea de llanura",
    "village_savanna": "Aldea de sabana", "village_snowy": "Aldea nevada", "village_taiga": "Aldea de taiga",
    "bastion_remnant": "Bastión en ruinas", "fortress": "Fortaleza del Nether", "nether_fossil": "Fósil del Nether",
    "ruined_portal_nether": "Portal en ruinas del Nether", "end_city": "Ciudad del End",
}


def explore_goals():
    return {c: len(v) for c, v in EXPLORE_BIOMES.items()} | {c: len(v) for c, v in EXPLORE_STRUCTURES.items()}


def generate_explore():
    base = os.path.join("data", NS)
    fn = os.path.join(base, "function", "gen")
    pred = os.path.join(base, "predicate", "explore")
    full = os.path.join(ROOT, pred)
    if os.path.isdir(full):
        for f in os.listdir(full):
            os.remove(os.path.join(full, f))
    scan = [HEADER, "# Interno: una vez por segundo, como un jugador en survival o aventura y en su posición.\n",
            "data modify storage secret_milestones:tmp ex set value {}\n",
            "execute store result storage secret_milestones:tmp ex.id int 1 run scoreboard players get @s sm.id\n"]
    for dim, cb, cs in EXPLORE_DIMS:
        scan.append(f"execute if dimension minecraft:{dim} run return run function {NS}:gen/explore_{dim}\n")
        lines = [HEADER, f"# Interno: el bioma y las estructuras donde está @s, en {dim}\n"]
        for b in EXPLORE_BIOMES[cb]:
            lines.append(f'execute if biome ~ ~ ~ minecraft:{b} run function {NS}:milestone/explore_all/hit {{c:"{cb}",k:"{b}"}}\n')
        for k, ids in EXPLORE_STRUCTURES[cs]:
            write(os.path.join(pred, f"{k}.json"), json.dumps(
                {"type": "minecraft:location_check",
                 "predicate": {"structures": [f"minecraft:{i}" for i in ids] if len(ids) > 1 else f"minecraft:{ids[0]}"}},
                indent=2) + "\n")
            lines.append(f'execute if predicate {NS}:explore/{k} run function {NS}:milestone/explore_all/hit {{c:"{cs}",k:"{k}"}}\n')
        write(os.path.join(fn, f"explore_{dim}.mcfunction"), "".join(lines))
    write(os.path.join(fn, "explore_scan.mcfunction"), "".join(scan))
    goals = explore_goals()
    write(os.path.join(fn, "explore_goal.mcfunction"),
          HEADER + "# Biomas y estructuras de las tres dimensiones\n"
          + f"scoreboard players set #explore_goal sm.calc {sum(goals.values())}\n")
    # El panel muestra también a los desconectados: todo sale de storage, no de los scores
    prog = [HEADER, "# Interno: {id}. Fila del panel\n",
            f"$function {NS}:milestone/explore_all/sum {{id:$(id)}}\n",
            f"execute store result storage {NS}:tmp row.t int 1 run scoreboard players get #s sm.calc\n"]
    for c in goals:
        prog.append(f"$execute store result storage {NS}:tmp row.{c} int 1 run data get storage {NS}:explore p$(id).{c}\n")
    prog.append(f"function {NS}:gen/explore_progress_text with storage {NS}:tmp row\n")
    write(os.path.join(fn, "explore_progress.mcfunction"), "".join(prog))
    g = goals
    write(
        os.path.join(fn, "explore_progress_text.mcfunction"),
        HEADER + "# Interno: lo que dejó gen/explore_progress en tmp row\n"
        + f'$data modify storage {NS}:tmp line set value {{text:"  $(t)/{sum(g.values())} lugares",color:"{CHORUS_COLOR}",extra:['
        + f'{{text:"\\nBiomas: Overworld $(ob)/{g["ob"]}  ·  Nether $(nb)/{g["nb"]}  ·  End $(eb)/{g["eb"]}",color:"gray"}},'
        + f'{{text:"\\nEstructuras: Overworld $(os)/{g["os"]}  ·  Nether $(ns)/{g["ns"]}  ·  End $(es)/{g["es"]}",color:"gray"}}]}}\n',
    )
    # Lo que le falta a un jugador en cada categoría (StatsCraft, con la meta ya revelada: link/missing)
    for c in goals:
        if c in EXPLORE_BIOMES:
            places = [(b, {"translate": f"biome.minecraft.{b}"}) for b in EXPLORE_BIOMES[c]]
        else:
            places = [(k, {"text": STRUCTURE_NAMES[k]}) for k, _ in EXPLORE_STRUCTURES[c]]
        write(
            os.path.join(fn, "explore_missing", f"{c}.mcfunction"),
            HEADER + f"# Interno: {{id}}. {EXPLORE_NAMES[c]} que le faltan al jugador -> tmp lx\n"
            + "".join(f"$execute unless data storage {NS}:explore p$(id).{c}.{k} run "
                      f"data modify storage {NS}:tmp lx append value {snbt(t)}\n" for k, t in places),
        )
    print(f"exploración: {sum(len(v) for v in EXPLORE_BIOMES.values())} biomas y "
          f"{sum(len(v) for v in EXPLORE_STRUCTURES.values())} estructuras")


# La Fruta Interdimensional: una fruta de chorus que no se gasta (como el Eternal Feast: al comerla queda una copia
# marcada con refill:1b y gen/chorus_refill la cambia al tick siguiente). No alimenta (sin food, para no ser comida
# infinita) y no hace el teletransporte al azar de vanilla (consumable sin efectos): lo hace item/dimension_chorus.
# La recarga es propia, no el use_cooldown de vanilla: al cambiar de dimensión el cliente olvida sus recargas, y
# se quedaba comiendo sin terminar. Mientras recarga, la fruta es otra (cd:1b): no se puede comer (consumable que
# nunca termina, sin animación), sin brillo y gris en el resource pack; el clic derecho dice cuánto falta
# (advancement chorus_wait). Al terminar, gen/chorus_ready la vuelve a la normal.
# Si la cambias, cambia también su item en milestone/registry.
CHORUS_BASE = "minecraft:chorus_fruit"
CHORUS_COLOR = "#C77DFF"
CHORUS_COOLDOWN = 10  # segundos entre usos (gen/chorus_load)
# Dónde aterriza: la columna de destino y las de alrededor hasta CHORUS_RADIUS bloques, la más cercana primero.
#   Nether: el aire (pies y cabeza) más cercano a la altura de salida (entre 16 y 110), hasta CHORUS_DEPTH bloques
#           arriba o abajo, sobre un bloque firme (no lava, fuego, magma, bedrock del techo, enredaderas...).
#           Por tramos de altura: primero ±8 en todas las columnas, luego ±24, luego ±CHORUS_DEPTH.
#   Overworld: la superficie (heightmap), sin hojas a la altura del jugador; si no hay, encima de los árboles.
# Si no hay ninguno (roca maciza, un lago de lava), hace un hueco seguro en el destino, como el portal de vanilla
# cuando no encuentra lugar (item/dimension_chorus/carve): rompe 2 bloques (sueltan lo suyo) y tapa la lava y el fuego.
CHORUS_RADIUS = 8
CHORUS_DEPTH = 56
CHORUS_BANDS = [8, 24, CHORUS_DEPTH]
# El suelo donde no se aterriza
CHORUS_UNSAFE = ["#minecraft:air", "#minecraft:replaceable", "#minecraft:climbable", "#minecraft:fire",
                 "#minecraft:campfires", "minecraft:lava", "minecraft:magma_block", "minecraft:cactus",
                 "minecraft:sweet_berry_bush", "minecraft:wither_rose", "minecraft:powder_snow",
                 "minecraft:pointed_dripstone", "minecraft:bedrock"]
# En el Overworld el agua sí sirve (se cae al agua) y el aire no puede ser el suelo del heightmap
CHORUS_UNSAFE_OW = ["#minecraft:fire", "#minecraft:campfires", "minecraft:lava", "minecraft:magma_block",
                    "minecraft:cactus", "minecraft:sweet_berry_bush", "minecraft:wither_rose", "minecraft:powder_snow",
                    "minecraft:pointed_dripstone"]


def chorus_components(state):
    """state: "ready" (la que se come), "refill" (la copia que queda al comerla) o "cd" (recargando)."""
    data = {"ready": "", "refill": ",refill:1b", "cd": ",cd:1b"}[state]
    last = "" if state != "cd" else ',{text:"Recargando…",color:"dark_gray",italic:false}'
    use = ('{consume_seconds:1.6f,animation:"eat",sound:"minecraft:entity.generic.eat",has_consume_particles:true}'
           if state != "cd" else '{consume_seconds:100000,animation:"none",has_consume_particles:false}')
    return [
        ("minecraft:custom_name", f'{{text:"Fruta Interdimensional",color:"{CHORUS_COLOR}",italic:false}}'),
        ("minecraft:lore", '[{text:"Más fiable que una pistola de portales.",color:"gray",italic:true},'
                           '{text:"«Entrar y salir, Morty. Una aventura de 20 minutos.»",color:"dark_gray",italic:true}'
                           + last + ']'),
        ("minecraft:enchantment_glint_override", "false" if state == "cd" else "true"),
        ("minecraft:max_stack_size", "1"),
        ("!minecraft:food", "{}"),
        ("minecraft:consumable", use),
        ("minecraft:custom_data", '{secret_milestones:"dimension_chorus"' + data + '}'),
    ]


def chorus_item(state="ready"):
    """El ítem completo, como en /give: [componente=valor,...]. La lista lleva su copia de use_remainder."""
    comps = chorus_components(state)
    if state == "ready":
        copy = ",".join(f'"{k}":{v}' for k, v in chorus_components("refill"))
        comps += [("minecraft:use_remainder", f'{{id:"{CHORUS_BASE}",count:1,components:{{{copy}}}}}')]
    return CHORUS_BASE + "[" + ",".join(k if k.startswith("!") else f"{k}={v}" for k, v in comps) + "]"


def generate_chorus():
    fn = os.path.join("data", NS, "function", "gen")
    item, cd = chorus_item(), chorus_item("cd")
    write(os.path.join(fn, "chorus_give.mcfunction"),
          HEADER + "# Interno: da la Fruta Interdimensional a @s (lo usa reward/dimension_chorus)\n" + f"give @s {item} 1\n")
    write(os.path.join(fn, "chorus_load.mcfunction"),
          HEADER + "# Recarga de la Fruta Interdimensional, en ticks\n"
          + f"scoreboard players set #chorus_cd sm.calc {CHORUS_COOLDOWN * 20}\n")
    mark = f'{CHORUS_BASE}[minecraft:custom_data~{{secret_milestones:"dimension_chorus",refill:1b}}]'
    base = CHORUS_BASE.split(":")[1]
    write(
        os.path.join(fn, "chorus_refill.mcfunction"),
        HEADER + "# Interno: cada tick, para quien tiene en una mano la copia que dejó al comerla.\n"
        + "# La cambia por la fruta recargando y viaja. Lo comido con ella no suma para el hito del banquete.\n"
        + f"execute if items entity @s weapon.mainhand {mark} run item replace entity @s weapon.mainhand with {cd}\n"
        + f"execute if items entity @s weapon.offhand {mark} run item replace entity @s weapon.offhand with {cd}\n"
        + "scoreboard players set @s sm.csync 20\n"
        + (f"scoreboard players remove @s[scores={{sm.f.{base}=1..}}] sm.f.{base} 1\n" if base in FOOD_STATS else "")
        + f"execute at @s run function {NS}:item/dimension_chorus/eaten\n",
    )
    cdp = f'{CHORUS_BASE}[minecraft:custom_data~{{secret_milestones:"dimension_chorus",cd:1b}}]'
    slots = [f"container.{i}" for i in range(36)] + ["weapon.offhand", "player.cursor"]
    write(
        os.path.join(fn, "chorus_ready.mcfunction"),
        HEADER + "# Interno: terminó la recarga de @s: las frutas que lleva vuelven a poder comerse\n"
        + "".join(f"execute if items entity @s {sl} {cdp} run item replace entity @s {sl} with {item}\n" for sl in slots),
    )
    write(os.path.join("data", NS, "advancement", "chorus_wait.json"), json.dumps({
        "criteria": {"use": {"trigger": "minecraft:using_item", "conditions": {"item": {
            "items": CHORUS_BASE, "predicates": {"minecraft:custom_data": '{secret_milestones:"dimension_chorus",cd:1b}'}}}}},
        "rewards": {"function": f"{NS}:item/dimension_chorus/wait"}}, indent=2) + "\n")
    tags = os.path.join("data", NS, "tags", "block")
    write(os.path.join(tags, "chorus_unsafe.json"), json.dumps({"values": CHORUS_UNSAFE}, indent=2) + "\n")
    write(os.path.join(tags, "chorus_unsafe_ow.json"), json.dumps({"values": CHORUS_UNSAFE_OW}, indent=2) + "\n")
    # Lo que tapa item/dimension_chorus/carve alrededor del hueco
    write(os.path.join(tags, "chorus_hazard.json"), json.dumps({"values": ["minecraft:lava", "#minecraft:fire"]}, indent=2) + "\n")

    r = CHORUS_RADIUS
    cols = sorted([(x, z) for x in range(-r, r + 1) for z in range(-r, r + 1) if x * x + z * z <= r * r],
                  key=lambda c: (c[0] ** 2 + c[1] ** 2, c))
    off = lambda v: f"~{v}" if v else "~"  # noqa: E731
    land = f"function {NS}:item/dimension_chorus/land"
    # Nether: tramos de altura, y en cada uno todas las columnas de la más cercana a la más lejana
    nether = [HEADER, "# Interno: en el destino del Nether (centro del bloque, a la altura de salida). #cf = 1 si aterrizó.\n"]
    lo = 0
    for i, hi in enumerate(CHORUS_BANDS):
        # Primero abajo: en el Nether lo de arriba suele ser el techo
        ys = ([0] if lo == 0 else []) + [y for d in range(lo + 1, hi + 1) for y in (-d, d)]
        col = [HEADER, f"# Interno: una columna del Nether, de ±{lo} a ±{hi} bloques de la altura de salida (la más cercana primero)\n"]
        for y in ys:
            col.append(f"execute positioned ~ {off(y)} ~ if block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air "
                       f"unless block ~ ~-1 ~ #{NS}:chorus_unsafe run return run {land}\n")
        write(os.path.join(fn, "chorus_column", f"band{i}.mcfunction"), "".join(col))
        for x, z in cols:
            nether.append(f"execute if score #cf sm.calc matches 0 positioned {off(x)} ~ {off(z)} if loaded ~ ~ ~ "
                          f"run function {NS}:gen/chorus_column/band{i}\n")
        lo = hi
    nether.append(f'execute if score #cf sm.calc matches 0 run function {NS}:item/dimension_chorus/carve {{b:"minecraft:netherrack"}}\n')
    write(os.path.join(fn, "chorus_nether.mcfunction"), "".join(nether))
    over = [HEADER, "# Interno: en el destino del Overworld. Primero en el suelo (sin hojas donde quedaría el jugador),\n",
            "# si no hay, encima de los árboles. #cf = 1 si aterrizó.\n"]
    for x, z in cols:
        over.append(f"execute if score #cf sm.calc matches 0 positioned {off(x)} ~ {off(z)} if loaded ~ ~ ~ "
                    f"positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #{NS}:chorus_unsafe_ow "
                    f"unless block ~ ~ ~ #minecraft:leaves unless block ~ ~1 ~ #minecraft:leaves run {land}\n")
    for x, z in cols:
        over.append(f"execute if score #cf sm.calc matches 0 positioned {off(x)} ~ {off(z)} if loaded ~ ~ ~ "
                    f"positioned over motion_blocking unless block ~ ~-1 ~ #{NS}:chorus_unsafe_ow run {land}\n")
    over.append(f"execute if score #cf sm.calc matches 0 positioned over motion_blocking run function {NS}:item/dimension_chorus/carve "
                '{b:"minecraft:cobblestone"}\n')
    write(os.path.join(fn, "chorus_overworld.mcfunction"), "".join(over))
    print(f"fruta interdimensional: {len(cols)} columnas donde puede aterrizar")


# --- Hito 3: morir de todas las formas posibles en survival, y el Return by Death
# Una forma = un tipo de daño (damage_type) que da el golpe final. El predicate de daño solo mira tags,
# así que cada tipo tiene su propio tag en tags/damage_type/death/. El advancement death salta con el
# golpe que mata (entity_hurt_player llega después de morir, con time_since_death en 0).
# Revisado en el código de 26.4. No entran porque en survival no matan a un jugador, o no sin PvP:
#   dry_out         solo a los mobs de agua fuera del agua
#   falling_block   solo dañan al caer el yunque y la estalactita, y tienen su propio tipo
#   dragon_breath   no lo usa nada: el aliento del dragón hace indirect_magic
#   generic         solo /damage y entidades que no son jugadores
#   generic_kill    /kill
#   outside_border  el borde del mundo no se puede cruzar
#   player_attack   PvP
#   mace_smash      solo el mazo de un jugador (PvP)
DEATHS = """
arrow bad_respawn_point cactus campfire cramming drown ender_pearl explosion fall falling_anvil
falling_stalactite fireball fireworks fly_into_wall freeze hot_floor in_fire in_wall indirect_magic lava
lightning_bolt magic mob_attack mob_attack_no_aggro mob_projectile on_fire out_of_world player_explosion
sonic_boom spear spit stalagmite starve sting sulfur_cube_hot sweet_berry_bush thorns thrown trident
unattributed_fireball wind_charge wither wither_skull
""".split()
# El hambre solo mata en Difícil (en Normal deja medio corazón): fuera de Difícil no se pide
DEATH_HARD = "starve"
# De más fácil a más difícil: StatsCraft muestra las primeras 30 que faltan
DEATHS_EASY = """
fall lava drown mob_attack in_fire on_fire arrow cactus explosion hot_floor campfire sweet_berry_bush in_wall out_of_world
player_explosion freeze bad_respawn_point falling_anvil stalagmite fly_into_wall indirect_magic ender_pearl
falling_stalactite sting fireball spear wither trident mob_attack_no_aggro thorns
fireworks spit unattributed_fireball mob_projectile thrown sulfur_cube_hot wind_charge cramming starve magic
sonic_boom wither_skull lightning_bolt
""".split()
assert sorted(DEATHS_EASY) == sorted(DEATHS), "DEATHS_EASY y DEATHS no tienen las mismas formas"
# Nombres para la lista de lo que falta en StatsCraft
DEATH_NAMES = {
    "arrow": "Flecha", "bad_respawn_point": "Cama en el Nether o el End", "cactus": "Cactus", "campfire": "Fogata",
    "cramming": "Aplastado por entidades", "drown": "Ahogado", "ender_pearl": "Perla de ender",
    "explosion": "Explosión ajena", "fall": "Caída", "falling_anvil": "Yunque", "falling_stalactite": "Estalactita",
    "fireball": "Bola de fuego de un mob", "fireworks": "Cohete", "fly_into_wall": "Chocar con élitros",
    "freeze": "Congelado", "hot_floor": "Bloque de magma", "in_fire": "Fuego", "in_wall": "Asfixia en un bloque",
    "indirect_magic": "Magia de un mob o poción", "lava": "Lava", "lightning_bolt": "Rayo",
    "magic": "Flecha de daño de dispensador", "mob_attack": "Golpe de un mob", "mob_attack_no_aggro": "Embestida de cabra",
    "mob_projectile": "Bala de shulker", "on_fire": "Quemado", "out_of_world": "Vacío",
    "player_explosion": "Explosión propia", "sonic_boom": "Grito del Warden", "spear": "Lanza",
    "spit": "Escupitajo de llama", "stalagmite": "Estalagmita", "starve": "Hambre", "sting": "Abeja",
    "sulfur_cube_hot": "Cubo de azufre caliente", "sweet_berry_bush": "Bayas dulces", "thorns": "Espinas",
    "thrown": "Bola de hielo", "trident": "Tridente", "unattributed_fireball": "Bola de fuego de dispensador",
    "wind_charge": "Carga de viento", "wither": "Efecto Wither", "wither_skull": "Calavera del Wither",
}
assert sorted(DEATH_NAMES) == sorted(DEATHS), "DEATH_NAMES y DEATHS no tienen las mismas formas"
# Del golpe que mata: time_since_death vuelve a 0 al morir, y vivo vale 1 o más
DEAD = {
    "type": "minecraft:entity_properties",
    "entity": "this",
    "predicate": {
        "minecraft:type_specific/player": {
            "stats": [{"type": "minecraft:custom", "stat": "minecraft:time_since_death", "value": {"max": 0}}]
        }
    },
}


def generate_death():
    base = os.path.join("data", NS)
    # "any": cualquier muerte (también /kill o el PvP), para el Return by Death
    criteria = {"any": {"trigger": "minecraft:entity_hurt_player", "conditions": {"player": DEAD}}}
    for k in DEATHS:
        criteria[k] = {
            "trigger": "minecraft:entity_hurt_player",
            "conditions": {
                "player": DEAD,
                "damage": {"type": {"tags": [{"id": f"#{NS}:death/{k}", "expected": True}]}},
            },
        }
        write(os.path.join(base, "tags", "damage_type", "death", f"{k}.json"),
              json.dumps({"values": [f"minecraft:{k}"]}, indent=2) + "\n")
    advancement = {
        "criteria": criteria,
        "requirements": [list(criteria)],
        "rewards": {"function": f"{NS}:milestone/death_all/on_death"},
    }
    write(os.path.join(base, "advancement", "death.json"), json.dumps(advancement, indent=2) + "\n")
    hits = [HEADER + "# De qué murió (el tipo de daño del golpe final)\n"]
    for k in DEATHS:
        hits.append(
            f"execute if entity @s[advancements={{{NS}:death={{{k}=true}}}}] "
            f'run function {NS}:milestone/death_all/hit {{k:"{k}"}}\n'
        )
    write(os.path.join(base, "function", "gen", "death_hits.mcfunction"), "".join(hits))
    write(
        os.path.join(base, "function", "gen", "death_goal.mcfunction"),
        HEADER + f"# Formas de morir sin contar el hambre ({DEATH_HARD}, solo en Difícil), y con ella\n"
        + f"scoreboard players set #death_goal sm.calc {len(DEATHS) - 1}\n"
        + f"scoreboard players set #death_total sm.calc {len(DEATHS)}\n",
    )
    # Lo que le falta a un jugador (StatsCraft: link/missing). El hambre, solo si el server está en Difícil.
    write(
        os.path.join(base, "function", "gen", "death_missing.mcfunction"),
        HEADER + "# Interno: {id}. Formas de morir que le faltan al jugador -> tmp lx\n"
        + f"execute store result score #diff sm.calc run difficulty\n"
        + "".join(f"$execute {'if score #diff sm.calc matches 3 ' if k == DEATH_HARD else ''}unless data storage {NS}:deaths p$(id).{k} "
                  f"run data modify storage {NS}:tmp lx append value {snbt({'text': DEATH_NAMES[k]})}\n" for k in DEATHS_EASY),
    )
    print(f"muertes: {len(DEATHS)} formas")


# --- Hito 1: abrir 400 cofres de botín sin abrir, y la CleptoKey (doble botín)
# player_generates_container_loot salta cuando se genera el botín de un contenedor, y eso pasa una sola vez:
# la primera vez que alguien lo abre. Así solo cuentan los cofres que nadie había abierto. Romperlos o
# vaciarlos con una tolva también genera el botín, pero sin jugador: no cuenta.
# Los cofres, barriles y vagonetas con cofre de las estructuras (loot_table/chests/ de 26.4). No entran el
# cofre bonus del spawn, el dispensador del templo de la jungla ni las bóvedas de las trial chambers.
LOOT = """
abandoned_camp_common_chest abandoned_camp_secret_chest abandoned_mineshaft ancient_city ancient_city_ice_box
bastion_bridge bastion_hoglin_stable bastion_other bastion_treasure buried_treasure desert_pyramid
end_city_treasure igloo_chest jungle_temple nether_bridge pillager_outpost ruined_portal shipwreck_map
shipwreck_supply shipwreck_treasure simple_dungeon stronghold_corridor stronghold_crossing stronghold_library
trial_chambers/corridor trial_chambers/entrance trial_chambers/intersection trial_chambers/intersection_barrel
trial_chambers/supply underwater_ruin_big underwater_ruin_small village/village_armorer village/village_butcher
village/village_cartographer village/village_desert_house village/village_fisher village/village_fletcher
village/village_mason village/village_plains_house village/village_savanna_house village/village_shepherd
village/village_snowy_house village/village_taiga_house village/village_tannery village/village_temple
village/village_toolsmith village/village_weaponsmith woodland_mansion
""".split()
LOOT_GOAL = 400


def generate_loot():
    base = os.path.join("data", NS)
    # Un criterio por tabla: la CleptoKey necesita saber cuál se generó para tirarla otra vez.
    # El nombre del criterio no puede llevar "/" (el selector advancements= no lo lee).
    names = {t: t.replace("village/", "").replace("/", "_") for t in LOOT}
    criteria = {
        names[t]: {"trigger": "minecraft:player_generates_container_loot", "conditions": {"loot_tables": f"minecraft:chests/{t}"}}
        for t in LOOT
    }
    advancement = {
        "criteria": criteria,
        "requirements": [list(criteria)],
        "rewards": {"function": f"{NS}:milestone/loot_500/on_open"},
    }
    write(os.path.join(base, "advancement", "loot_open.json"), json.dumps(advancement, indent=2) + "\n")
    hits = [HEADER + "# Qué tabla de botín se generó (uno por cofre: más es un /advancement grant)\n"]
    for t in LOOT:
        hits.append(
            f"execute if entity @s[advancements={{{NS}:loot_open={{{names[t]}=true}}}}] "
            f'run function {NS}:milestone/loot_500/hit {{t:"chests/{t}"}}\n'
        )
    write(os.path.join(base, "function", "gen", "loot_hits.mcfunction"), "".join(hits))
    print(f"botín: {len(LOOT)} tipos de cofre")


# --- Hito 18: minar las menas de piedra (las de deepslate son del hito 19), y la Forge Pick que funde al minar
# Las mismas reglas que las menas del DeepMine: con Toque de seda no cuentan (la mena solo se consigue así,
# y al romperla sin él ya no vuelve), así cada mena natural cuenta una sola vez. Fortuna no ayuda: se
# cuentan bloques. Metas según cuánto sale de cada una en piedra: el oro y la redstone salen sobre todo en
# deepslate, y la esmeralda solo en las montañas. El diamante no entra: en piedra casi no sale.
# (bloque, meta, nombre en el panel)
ORES = [
    ("coal_ore", 15000, "Carbón"),
    ("copper_ore", 15000, "Cobre"),
    ("iron_ore", 8000, "Hierro"),
    ("redstone_ore", 2000, "Redstone"),
    ("lapis_ore", 1500, "Lapislázuli"),
    ("gold_ore", 1500, "Oro"),
    ("emerald_ore", 500, "Esmeralda"),
]
# Forge Pick (Fundición): todo bloque que suelte algo horneable lo suelta ya fundido (arena -> vidrio, patata ->
# patata asada, hierro crudo -> lingote...). Se copian las tablas de loot_table/blocks/ del jar de Minecraft y se
# les añade un furnace_smelt solo con este pico. La Fortuna queda como en vanilla: donde ya aplicaba (menas,
# cultivos) sale la misma cantidad, ya fundida; donde no aplicaba sigue sin aplicar.
JAR = os.environ.get("MC_JAR", os.path.expandvars(r"%APPDATA%/.minecraft/versions/26.4-pre-3/26.4-pre-3.jar"))


def generate_ores():
    fn = os.path.join("data", NS, "function", "gen")
    write(
        os.path.join(fn, "ore_load.mcfunction"),
        HEADER + "# Lo minado de cada mena de piedra desde el último tick\n"
        + "".join(f"scoreboard objectives add sm.or.{b} minecraft.mined:minecraft.{b}\n" for b, *_ in ORES)
        + f"scoreboard players set #ore_goal sm.calc {len(ORES)}\n",
    )
    write(os.path.join(fn, "ore_uninstall.mcfunction"),
          HEADER + "".join(f"scoreboard objectives remove sm.or.{b}\n" for b, *_ in ORES))
    write(
        os.path.join(fn, "ore_mined.mcfunction"),
        HEADER + "# Cada tick: lo minado de cada mena de piedra\n"
        + "".join(f'execute as @a[scores={{sm.or.{b}=1..}}] run function {NS}:milestone/ore_mine/ore {{k:"{b}",g:{g}}}\n'
                  for b, g, _ in ORES),
    )
    prog = [HEADER, "# Interno: {id}. Fila del panel\n",
            f"$execute store result storage {NS}:tmp row.done int 1 run data get storage {NS}:ores p$(id).done\n"]
    for b, *_ in ORES:
        prog.append(f"$execute store result storage {NS}:tmp row.{b} int 1 run data get storage {NS}:ores p$(id).{b}\n")
    prog.append(f"function {NS}:gen/ore_progress_text with storage {NS}:tmp row\n")
    write(os.path.join(fn, "ore_progress.mcfunction"), "".join(prog))
    rows = [ORES[i:i + 4] for i in range(0, len(ORES), 4)]
    extra = ['{text:"\\n' + "  ·  ".join(f"{n} $({b})/{g}" for b, g, n in row) + '",color:"gray"}' for row in rows]
    write(
        os.path.join(fn, "ore_progress_text.mcfunction"),
        HEADER + "# Interno: lo que dejó gen/ore_progress en tmp row\n"
        + f'$data modify storage {NS}:tmp line set value {{text:"  $(done)/{len(ORES)} menas",color:"#FF7A1A",extra:[{",".join(extra)}]}}\n',
    )
    print(f"menas: {len(ORES)} de piedra")


def smelt_inputs(z):
    """Ítems que tienen receta de horno (smelting), con los tags resueltos: {ítem: {lo que sale al fundirlo}}."""
    def tag(name, seen=()):
        ns, path = name.split(":") if ":" in name else ("minecraft", name)
        data = json.loads(z.read(f"data/{ns}/tags/item/{path}.json"))
        out = set()
        for v in data["values"]:
            v = v["id"] if isinstance(v, dict) else v
            out |= tag(v[1:], seen) if v.startswith("#") else {v}
        return out

    items = {}
    for f in z.namelist():
        if f.startswith("data/minecraft/recipe/") and f.endswith(".json"):
            r = json.loads(z.read(f))
            if r.get("type") != "minecraft:smelting":
                continue
            ing = r["ingredient"]
            for v in ing if isinstance(ing, list) else [ing]:
                for i in tag(v[1:]) if v.startswith("#") else {v}:
                    items.setdefault(i, set()).add(r["result"]["id"])
    return items


def generate_forge():
    import zipfile
    out = os.path.join("data", "minecraft", "loot_table", "blocks")
    if not os.path.isfile(JAR):
        print(f"forge pick: no está el jar ({JAR}), se dejan las tablas como están")
        return
    z = zipfile.ZipFile(JAR)
    smeltable = smelt_inputs(z)

    def names(node):
        if isinstance(node, dict):
            # Lo que solo sale con Toque de seda o tijeras no cuenta: la Forge Pick no tiene ninguno
            cond = json.dumps(node.get("condition", ""))
            if "can_silk_touch" in cond or "can_shear" in cond:
                return
            if node.get("type") == "minecraft:item" and "name" in node:
                yield node["name"]
            for v in node.values():
                yield from names(v)
        elif isinstance(node, list):
            for v in node:
                yield from names(v)

    smelt = {"type": "minecraft:furnace_smelt",
             "condition": {"type": "minecraft:match_tool",
                           "predicate": {"predicates": {"minecraft:custom_data": {NS: "forge_pick"}}}}}
    full = os.path.join(ROOT, out)
    if os.path.isdir(full):
        for f in os.listdir(full):
            os.remove(os.path.join(full, f))
    n = 0
    outs = set()
    prefix = "data/minecraft/loot_table/blocks/"
    for f in sorted(z.namelist()):
        if not (f.startswith(prefix) and f.endswith(".json")):
            continue
        table = json.loads(z.read(f))
        found = [i for i in names(table.get("pools", [])) if i in smeltable]
        if not found:
            continue
        for i in found:
            outs |= smeltable[i]
        mods = table.get("modifier", [])
        table["modifier"] = (mods if isinstance(mods, list) else [mods]) + [smelt]
        write(os.path.join(out, f[len(prefix):]), json.dumps(table, indent=2) + "\n")
        n += 1
    # Lo que puede salir fundido: item/forge_pick/mined lo hace salir humeando
    write(os.path.join("data", NS, "tags", "item", "forge_out.json"),
          json.dumps({"values": sorted(outs)}, indent=2) + "\n")
    print(f"forge pick: {n} tablas de bloques funden ({len(outs)} ítems fundidos posibles)")


# --- Hitos 18 y 19: las menas colocadas no cuentan al minarlas (el mismo método que el debris del hito 11)
# Con o sin Toque de seda cuentan las menas naturales. Cada mena colocada se anota por su posición exacta
# y de qué mena es (storage ore_marks), para todo el server: al minarla no cuenta para nadie, y colocar no
# resta progreso. placed_block evalúa con origen en el centro del bloque: la distancia al jugador en cada eje
# dice en qué franja [k, k+1) está, y gen/ore_candidates prueba los 8 bloques posibles.
def ore_blocks():
    return [b for b, *_ in ORES] + [b for b, _, _, k in DEEP if k == "ore"]


def generate_ore_marks():
    base = os.path.join("data", NS)
    blocks = ore_blocks()
    write(os.path.join(base, "tags", "block", "ores.json"),
          json.dumps({"values": [f"minecraft:{b}" for b in blocks]}, indent=2) + "\n")
    criteria, groups, hits = {}, [], [HEADER + "# En qué franja de cada eje quedó la mena colocada\n"]
    for axis in "xyz":
        group = []
        for k in range(PLACE_REACH + 1):
            far = k == PLACE_REACH
            name = f"{axis}{k}"
            band = {"min": float(k)} if far else {"min": float(k), "max": k + 1 - 1e-9}
            criteria[name] = {
                "trigger": "minecraft:placed_block",
                "conditions": {
                    "location": {
                        "type": "minecraft:all_of",
                        "terms": [
                            {"type": "minecraft:match_block", "blocks": f"#{NS}:ores"},
                            {
                                "type": "minecraft:entity_properties",
                                "entity": "this",
                                "predicate": {"minecraft:distance": {axis: band}},
                            },
                        ],
                    }
                },
            }
            group.append(name)
            hits.append(
                f"execute if entity @s[advancements={{{NS}:ore_place={{{name}=true}}}}] "
                f'run function {NS}:milestone/debris_beacon/hit {{axis:"{axis}",o:"{k + 0.5 - 1e-6:.6f}",e:"{k + 0.5 + 1e-6:.6f}"}}\n'
            )
        groups.append(group)
    advancement = {"criteria": criteria, "requirements": groups, "rewards": {"function": f"{NS}:milestone/ore_mark/on_place"}}
    write(os.path.join(base, "advancement", "ore_place.json"), json.dumps(advancement, indent=2) + "\n")
    fn = os.path.join(base, "function", "gen")
    write(os.path.join(fn, "ore_place_hits.mcfunction"), "".join(hits))
    cand = [HEADER + "# Interno: {x, y, z, xe, ye, ze}. Los bloques donde pudo quedar, el más probable primero\n"]
    edges = sorted([(i, j, k) for i in (0, 1) for j in (0, 1) for k in (0, 1)], key=sum)
    for edge in edges:
        for sx in ("", "-"):
            for sy in ("", "-"):
                for sz in ("", "-"):
                    where = " ".join(
                        f"~{sign}$({axis}{'e' if e else ''})" for sign, axis, e in zip((sx, sy, sz), "xyz", edge)
                    )
                    cand.append(
                        f"$execute if score #found sm.calc matches 0 positioned {where} "
                        f"if block ~ ~ ~ #{NS}:ores run function {NS}:milestone/ore_mark/candidate\n"
                    )
    write(os.path.join(fn, "ore_candidates.mcfunction"), "".join(cand))
    write(
        os.path.join(fn, "ore_kind.mcfunction"),
        HEADER + "# Interno: en el bloque de una mena. Deja cuál es en tmp pl.b\n"
        + "".join(f'execute if block ~ ~ ~ minecraft:{b} run return run data modify storage {NS}:tmp pl.b set value "{b}"\n'
                  for b in blocks),
    )
    around = [HEADER + "# Las 27 zonas alrededor del jugador, primero la suya\n"]
    for x, y, z in [(x, y, z) for x in (0, -1, 1) for y in (0, -1, 1) for z in (0, -1, 1)]:
        around.append(f"execute if score #left sm.calc matches 1.. run function {NS}:milestone/ore_mark/scan {{x:{x},y:{y},z:{z}}}\n")
    write(os.path.join(fn, "ore_around.mcfunction"), "".join(around))
    print(f"menas colocadas: {len(blocks)} menas que se anotan")


# --- Estadísticas para StatsCraft (si está instalado) ---------------------------------------------
# Lo que ven los jugadores en StatsCraft cuando el admin activa la estadística de un hito. Nunca sale el
# nombre de la recompensa: el hito se llama "Hito Secreto #N" (N = su número en milestone/registry) y el
# ícono es lo que se pide, no el premio. Cada parte es un ranking: los jugadores ven cuánto llevan,
# y la meta (g) solo se usa para marcar "✔ Completado"; en su lugar sale "???".
#   n  = nombre de la parte      f = formato en StatsCraft: n número, d distancia (cm), h corazones
#                                    (décimas de vida), g días del juego (ticks), b bloques
#   fn = cómo se lee (link/val/<fn>): "get" lee storage secret_milestones:<s> p<id><k>
#   g  = meta (0 = la pone la carga, como la del arco que cambia con la versión)
FOOD_NAMES = {
    "apple": "Manzana", "baked_potato": "Papa asada", "beef": "Res cruda", "beetroot": "Remolacha",
    "beetroot_soup": "Sopa de remolacha", "bread": "Pan", "carrot": "Zanahoria", "chicken": "Pollo crudo",
    "chorus_fruit": "Fruta de chorus", "cod": "Bacalao crudo", "cooked_beef": "Filete", "cooked_chicken": "Pollo asado",
    "cooked_cod": "Bacalao asado", "cooked_mutton": "Cordero asado", "cooked_porkchop": "Chuleta asada",
    "cooked_rabbit": "Conejo asado", "cooked_salmon": "Salmón asado", "cookie": "Galleta", "dried_kelp": "Kelp seco",
    "glow_berries": "Bayas luminosas", "golden_apple": "Manzana de oro", "golden_carrot": "Zanahoria dorada",
    "honey_bottle": "Miel", "melon_slice": "Rodaja de melón", "mushroom_stew": "Estofado de champiñones",
    "mutton": "Cordero crudo", "poisonous_potato": "Papa venenosa", "porkchop": "Chuleta cruda", "potato": "Papa",
    "pufferfish": "Pez globo", "pumpkin_pie": "Pastel de calabaza", "rabbit": "Conejo crudo",
    "rabbit_stew": "Estofado de conejo", "rotten_flesh": "Carne podrida", "salmon": "Salmón crudo",
    "spider_eye": "Ojo de araña", "suspicious_stew": "Estofado sospechoso", "sweet_berries": "Bayas dulces",
    "tropical_fish": "Pez tropical", "cake": "Torta (porción)",
}
RED_NAMES = {
    "repeater": "Repetidor", "comparator": "Comparador", "piston": "Pistón", "sticky_piston": "Pistón pegajoso",
    "observer": "Observador", "dispenser": "Dispensador", "dropper": "Dropper", "hopper": "Tolva",
    "redstone_torch": "Antorcha de redstone", "redstone_lamp": "Lámpara de redstone", "lever": "Palanca",
    "target": "Diana", "daylight_detector": "Sensor de luz solar", "tripwire_hook": "Gancho de cuerda",
    "note_block": "Bloque musical", "crafter": "Crafter",
}


def part(n, s="", k="", f="n", g=0, fn="get"):
    return {"n": n, "s": s, "k": k, "fn": fn, "f": f, "g": g}


# Partes con lista de lo que falta (miss) que se ve aunque nadie haya completado el hito
ALWAYS = {"always": 1}


def stats_list():
    """Un hito por entrada. El orden no importa: el número sale de milestone/registry."""
    deep = [part(name, "deep", "." + b, g=goal) for b, goal, name, _ in DEEP]
    crops = [part(c[6], "harvest", "." + c[0], g=c[5]) for c in CROPS] + [part(f[2], "harvest", "." + f[0], g=f[1]) for f in FRUITS]
    red = [part("Total", fn="red_sum", g=RED_GOAL * len(RED_ITEMS))] + [part(RED_NAMES[r], "redstone", "." + r, g=RED_GOAL) for r in RED_ITEMS]
    food = [part("Total", fn="feast_sum", g=FOOD_GOAL * len(FOOD_STATS))] + [part(FOOD_NAMES[k], "feast", "." + k, g=FOOD_GOAL) for k in FOOD_STATS]
    B, I = "minecraft:blocks", "minecraft:items"
    return [
        ("stone_1m", "Minar piedra (stone, granito, diorita, andesita, tuff, netherrack, basalto, blackstone...)", B, "block/stone",
         [part("Piedras", "stone", ".valid", g=1000000)]),
        ("vault_open", "Abrir bóvedas de las cámaras de pruebas", B, "block/vault_front_on",
         [part("Bóvedas normales", "vaults", ".n", g=100), part("Bóvedas ominosas", "vaults", ".o", g=30)]),
        ("bow_all", "Matar con arco a cada tipo de mob", I, "item/arrow", [part("Tipos de mob", "bow", "") | {"miss": "bow_missing"} | ALWAYS]),
        ("death_all", "Morir de cada forma posible en survival", I, "item/bone",
         [part("Formas de morir", fn="death_all", g=len(DEATHS)) | {"miss": "death_missing"} | ALWAYS]),
        ("loot_500", "Abrir cofres de botín de estructuras que nadie había abierto", I, "item/chest_minecart",
         [part("Cofres de botín", "loot", ".valid", g=LOOT_GOAL)]),
        ("debris_beacon","Minar ancient debris", B, "block/ancient_debris_side", [part("Ancient debris", "debris", ".valid", g=5904)]),
        ("treasure_500", "Pescar tesoros en aguas abiertas", I, "item/name_tag", [part("Tesoros pescados", "fishing", ".valid", g=500)]),
        ("farlands", "Llegar lejos del centro del mundo (X o Z), en el Overworld o el End", I, "item/map",
         [part("Distancia máxima", "farlands", "", f="b", g=1000000)]),
        ("redstone_1000", "Craftear cada componente de redstone", I, "item/redstone", red),
        ("life_1000", "Sobrevivir sin morir (tiempo jugado, sin AFK)", I, "item/clock_00",
         [part("Días sin morir", "life", "", f="g", g=24000000)]),
        ("log_100k", "Talar troncos", B, "block/oak_log", [part("Troncos", "logs", ".valid", g=100000)]),
        ("ore_mine", "Minar menas de piedra (no de deepslate)", B, "block/iron_ore",
         [part(name, "ores", "." + b, g=goal) for b, goal, name in ORES]),
        ("deep_mine", "Minar en las cuevas profundas", B, "block/deepslate", deep),
        ("soil_250k", "Excavar bloques blandos (tierra, arena, grava, nieve, barro...)", B, "block/dirt",
         [part("Bloques blandos", "soils", ".valid", g=250000)]),
        ("movement", "Moverte agachado, corriendo y saltando", I, "item/feather",
         [part("Agachado", "moves", ".c", f="d", g=30000000), part("Corriendo", "moves", ".s", f="d", g=100000000),
          part("Saltos", "moves", ".j", g=100000)]),
        ("villager_deal", "Tradear, curar aldeanos zombi y matar aldeanos", I, "item/emerald",
         [part("Trades", "villagers", ".t", g=20000), part("Curas", "villagers", ".c", g=200),
          part("Aldeanos matados", "villagers", ".k", g=1000)]),
        ("hurt", "Aguantar daño de los mobs (antes de la armadura)", I, "item/golden_apple",
         [part("Golpes", "hurt", ".mel", f="h", g=1000000), part("Proyectiles", "hurt", ".pro", f="h", g=500000),
          part("Explosiones", "hurt", ".exp", f="h", g=200000), part("Fuego y lava", "hurt", ".fir", f="h", g=200000),
          part("Jefes", "hurt", ".bos", f="h", g=100000)]),
        ("armor_set", "Conseguir las piezas de armadura secretas", I, "item/armor_stand",
         [part("Piezas conseguidas", fn="armor_set", g=4)]),
        ("harvest", "Cosechar cultivos maduros", I, "item/wheat", crops),
        ("tool_set", "Conseguir las herramientas secretas", I, "item/iron_pickaxe", [part("Herramientas conseguidas", fn="tool_set", g=4)]),
        ("feast_500", "Comer de cada comida del juego", I, "item/cooked_beef", food),
        ("explore_all", "Explorar los biomas y las estructuras de las tres dimensiones", I, "item/spyglass",
         [part(EXPLORE_NAMES[c], "explore", "." + c, g=g) | {"miss": f"explore_missing/{c}"} for c, g in explore_goals().items()]),
        ("weapon_set", "Conseguir las armas secretas", I, "item/iron_sword", [part("Armas conseguidas", fn="weapon_set", g=3)]),
        ("platinum", "Completar todos los hitos secretos", I, "item/nether_star",
         [part("Hitos obtenidos", fn="platinum", g=len(registry()) - 1)]),
    ]


def snbt(v):
    if isinstance(v, int):
        return str(v)
    if isinstance(v, str):
        return json.dumps(v, ensure_ascii=False)
    if isinstance(v, list):
        return "[" + ",".join(snbt(x) for x in v) + "]"
    return "{" + ",".join(f"{k}:{snbt(x)}" for k, x in v.items()) + "}"


def generate_stats():
    fn = os.path.join("data", NS, "function", "gen")
    # El número de cada hito es su posición en milestone/registry (lo mismo que usa el panel)
    with open(os.path.join(ROOT, "data", NS, "function", "milestone", "registry.mcfunction"), encoding="utf-8") as f:
        order = re.findall(r'milestones append value \{id:"([a-z0-9_]+)"', f.read())
    defs = {d[0]: d for d in stats_list()}
    assert sorted(order) == sorted(defs), f"stats_list y milestone/registry no tienen los mismos hitos: {sorted(set(order) ^ set(defs))}"
    hitos = [{"num": i + 1, "id": mid, "need": defs[mid][1], "atlas": defs[mid][2], "sprite": defs[mid][3], "parts": defs[mid][4]}
             for i, mid in enumerate(order)]
    write(
        os.path.join(fn, "stats.mcfunction"),
        HEADER + "# Lo que muestra StatsCraft de cada hito (ver tools/generate.py, stats_list). Lo lee link/.\n"
        + f"data modify storage {NS}:db stats set value {snbt(hitos)}\n"
        + "# La meta del arco cambia con la versión del juego\n"
        + f'execute store result storage {NS}:db stats[{{id:"bow_all"}}].parts[0].g int 1 run scoreboard players get #bow_goal sm.calc\n',
    )
    write(
        os.path.join(fn, "stats_all_on.mcfunction"),
        HEADER + "# Interno: activa la estadística de todos los hitos\n"
        + "".join(f"data modify storage {NS}:link on.{h['id']} set value 1b\n" for h in hitos),
    )
    print(f"estadísticas: {len(hitos)} hitos, {sum(len(h['parts']) for h in hitos)} rankings")


# --- Hito 24 (Platino) y los objetos de hito ---------------------------------------------------------
# Cómo se reconoce cada recompensa en un inventario. Casi todas llevan custom_data con su nombre; el arco y el
# Chunk Destroyer no, y se reconocen por encantamientos que en survival no se pueden juntar.
REWARD_PRED = {
    "chaos_bow": 'minecraft:bow[minecraft:enchantments~[{enchantments:"minecraft:infinity"},{enchantments:"minecraft:mending"}]]',
    "chunk_destroyer": 'minecraft:netherite_pickaxe[minecraft:enchantments~[{enchantments:"minecraft:efficiency",levels:{min:10}}]]',
}
PLATINUM = "platinum"


def registry():
    """(id, reward) de cada hito, en el orden de milestone/registry."""
    with open(os.path.join(ROOT, "data", NS, "function", "milestone", "registry.mcfunction"), encoding="utf-8") as f:
        return re.findall(r'milestones append value \{id:"([a-z0-9_]+)",reward:"([a-z0-9_]+)"', f.read())


# --- Lore de las recompensas: los ítems que ya existían con el lore viejo (el que explicaba cómo se usan) se
# actualizan solos al tenerlos encima (gen/relore, una vez por segundo). Se reconoce el lore viejo exacto, así
# un ítem ya actualizado no se vuelve a tocar. (recompensa, ítem, lore viejo, lore nuevo); el nuevo es el de
# reward/<recompensa> (y el de chorus_components para la Fruta Interdimensional).
def _lore(*lines):
    return "[" + ",".join(lines) + "]"


def _g(t, c="gray", i="true"):
    return f'{{text:"{t}",color:"{c}",italic:{i}}}'


def _old(*t, last=None):
    return [_g(x, i="false") for x in t] + ([last] if last else [])


_CHORUS_OLD = _old("Cómela para cruzar de dimensión:", "Overworld → Nether (X y Z ÷ 8)", "Nether → Overworld (X y Z × 8)",
                   "End → Overworld (mismas X y Z)")
_GEM_LORE = _lore(_g("La gema que guarda el tiempo de cada aldea."), _g("«Dormammu, vengo a negociar.»", "dark_gray"))
RELORE = [
    ("cleptokey", "minecraft:trial_key",
     _lore(*_old("En la segunda mano: doble botín en", "los cofres que nadie había abierto"), _g("No abre bóvedas", "dark_gray", "false")),
     _lore(_g("El caballero ladrón nunca se lleva la mitad."), _g("Donde nadie ha mirado, toma el doble."), _g("— A. L.", "dark_gray"))),
    ("return_by_death", "minecraft:recovery_compass",
     _lore(*_old("Suéltala (Q): vuelves a donde moriste", "Una vez por muerte. No se pierde al morir.")),
     _lore(_g("Todo cazador muere en el primer capítulo."), _g("Él se negó a quedarse muerto."),
           _g("[ SISTEMA: Regresión disponible ]", "#9B59D0", "false"))),
    ("master_key", "minecraft:ominous_trial_key",
     _lore(*_old("Clic derecho en una bóveda: la abre", "Normal u ominosa, aunque ya la hayas abierto"),
           _g("Recarga: 5 min (normal) / 10 min (ominosa)", "dark_gray", "false")),
     _lore(_g("Ninguna bóveda le dice que no."), _g("Ni siquiera las ominosas."))),
    ("red_power", "minecraft:trial_key",
     _lore(*_old("Clic derecho: gira el bloque", "Agachado en repetidores, comparadores y contenedores")),
     _lore(_g("La herramienta perfecta del jugador técnico."), _g("Ningún circuito vuelve a mirar al lado equivocado."))),
    ("control_gem", "minecraft:emerald",
     _lore(*_old("En la mano: Héroe de la aldea V", "Suéltala: repone el stock de los", "aldeanos a 16 bloques (recarga: 5 min)")),
     _GEM_LORE),
    # La primera versión del lore nuevo decía "ojo"
    ("control_gem", "minecraft:emerald",
     _lore(_g("El ojo que guarda el tiempo de cada aldea."), _g("«Dormammu, vengo a negociar.»", "dark_gray")), _GEM_LORE),
    ("platinum_relic", "minecraft:nether_star",
     _lore(*_old("Clic derecho: recupera una recompensa", "de hito que hayas perdido"), _g("Cada una, una sola vez", "dark_gray", "false")),
     _lore(_g("Completaste cada secreto de este mundo."), _g("Pocos llegan hasta aquí. Tú lo lograste."),
           _g("¡Felicidades, leyenda!", "#E5E4E2", "false"))),
    # La fruta lista y la que recarga (el ítem entero se vuelve a armar al comerla, pero guardada no)
    ("dimension_chorus", "minecraft:chorus_fruit",
     _lore(*_CHORUS_OLD, _g("Recarga: 10 s", "dark_gray", "false")), None),
    ("dimension_chorus", "minecraft:chorus_fruit",
     _lore(*_CHORUS_OLD, _g("Recargando…", "dark_gray")), "cd"),
]


def generate_relore():
    fn = os.path.join("data", NS, "function", "gen")
    slots = [f"container.{i}" for i in range(36)] + ["weapon.offhand"]
    main = [HEADER, "# Interno: una vez por segundo, para cada jugador. Cambia el lore viejo de las recompensas que lleva.\n"]
    for k, (r, item, old, new) in enumerate(RELORE):
        if new is None or new == "cd":  # la Fruta Interdimensional: el lore de chorus_components
            new = chorus_components(new or "ready")[1][1]
        pred = f'{item}[minecraft:custom_data~{{{NS}:"{r}"}},minecraft:lore={old}]'
        mod = f'{{type:"minecraft:set_lore",lore:{new},mode:"replace_all"}}'
        main.append(f"execute if items entity @s container.* {pred} run function {NS}:gen/relore/{k}\n")
        main.append(f"execute if items entity @s weapon.offhand {pred} run function {NS}:gen/relore/{k}\n")
        write(os.path.join(fn, "relore", f"{k}.mcfunction"),
              HEADER + f"# Interno: el lore nuevo de {r} en cada espacio que tiene el viejo\n"
              + "".join(f"execute if items entity @s {sl} {pred} run item modify entity @s {sl} {mod}\n" for sl in slots))
    write(os.path.join(fn, "relore.mcfunction"), "".join(main))
    print(f"lore: {len(RELORE)} versiones viejas")


# --- TheMasterKey y Control Gem recargando: como la Fruta Interdimensional, mientras recarga el ítem lleva cd:1b
# en su custom_data (sin brillo), y Secret-Milestones-RP lo dibuja apagado. Al terminar pasa a cd:0b.
# gen/cd/<recompensa>_on y _off cambian todas las que lleva encima @s. (recompensa, ítem)
CD_MARK = [("master_key", "minecraft:ominous_trial_key"), ("control_gem", "minecraft:emerald")]


def generate_cd_mark():
    fn = os.path.join("data", NS, "function", "gen", "cd")
    slots = [f"container.{i}" for i in range(36)] + ["weapon.offhand", "player.cursor"]
    for r, item in CD_MARK:
        for state, val, glint, sel in (("on", "1b", "false", "unless"), ("off", "0b", "true", "if")):
            pred = f'{item}[minecraft:custom_data~{{{NS}:"{r}"}}]'
            marked = f'{item}[minecraft:custom_data~{{{NS}:"{r}",cd:1b}}]'
            mod = (f'[{{type:"minecraft:set_custom_data",tag:{{cd:{val}}}}},'
                   f'{{type:"minecraft:set_components",components:{{"minecraft:enchantment_glint_override":{glint}}}}}]')
            write(os.path.join(fn, f"{r}_{state}.mcfunction"),
                  HEADER + f"# Interno: {r} de @s {'empieza' if state == 'on' else 'termina'} la recarga\n"
                  + "".join(f"execute if items entity @s {sl} {pred} {sel} items entity @s {sl} {marked} "
                            f"run item modify entity @s {sl} {mod}\n" for sl in slots))
    print(f"recarga visible: {len(CD_MARK)} recompensas")


# --- Control Gem: al reponer el stock se dibuja en el suelo un reloj verde del tamaño del alcance, con dos
# manecillas que giran hacia atrás (item/control_gem/clock). Aquí van el círculo y las manecillas.
CLOCK_RADIUS = 32      # el alcance de la gema (item/control_gem/pulse)
CLOCK_POINTS = 112     # puntos del círculo
CLOCK_RING = "minecraft:dust{color:[0.17,0.85,0.42],scale:1.6}"
CLOCK_MARK = "minecraft:dust{color:[0.75,1.0,0.8],scale:2.0}"
CLOCK_MINUTE = ("minecraft:dust{color:[0.55,1.0,0.65],scale:1.3}", 27)  # (partícula, largo)
CLOCK_HOUR = ("minecraft:dust{color:[0.08,0.62,0.3],scale:2.2}", 17)


def generate_clock():
    import math

    fn = os.path.join("data", NS, "function", "gen")
    f = lambda v: f"{v:.2f}".rstrip("0").rstrip(".")  # noqa: E731
    part = lambda p, x, z: f"particle {p} ~{f(x)} ~0.15 ~{f(z)} 0 0 0 0 1 force @a[distance=..128]\n"  # noqa: E731
    ring = [HEADER, f"# Interno: en el centro del reloj. El círculo de {CLOCK_RADIUS} bloques y las 12 marcas de las horas\n"]
    for k in range(CLOCK_POINTS):
        a = 2 * math.pi * k / CLOCK_POINTS
        ring.append(part(CLOCK_RING, CLOCK_RADIUS * math.sin(a), CLOCK_RADIUS * math.cos(a)))
    for h in range(12):
        a = 2 * math.pi * h / 12
        for d in (1.2, 2.4, 3.6):
            r = CLOCK_RADIUS - d
            ring.append(part(CLOCK_MARK, r * math.sin(a), r * math.cos(a)))
    write(os.path.join(fn, "clock_ring.mcfunction"), "".join(ring))
    for name, (p, n) in (("minute", CLOCK_MINUTE), ("hour", CLOCK_HOUR)):
        write(os.path.join(fn, f"clock_{name}.mcfunction"),
              HEADER + f"# Interno: la manecilla de {'los minutos' if name == 'minute' else 'las horas'}, hacia donde mira la ejecución\n"
              + "".join(f"particle {p} ^ ^0.2 ^{k} 0 0 0 0 1 force @a[distance=..128]\n" for k in range(1, n + 1)))
    print(f"reloj: {CLOCK_POINTS} puntos de {CLOCK_RADIUS} bloques")


# --- Anzuelo del Abismo: el gancho. El corcho se clava donde choca (fuera del agua) y al recoger el sedal empuja
# al jugador hacia ahí (item/abyss_hook/pull). El empuje lo da el encantamiento secret_milestones:grapple de la
# caña, como el del Dash Shadow, pero apply_impulse va en las coordenadas de la cámara (izquierda, arriba,
# adelante) y la dirección del gancho es cualquiera: pull la pasa a esas coordenadas y cada una se arma sumando
# potencias de 2 (de 0,01 a 2,56 bloques por tick), un bit por objetivo sm.g<eje><bit> (-1, 0 o 1).
GRAPPLE_BITS = 9   # hasta 5,11 bloques por tick por eje (pull limita el empuje a 3)


def generate_grapple():
    fn = os.path.join("data", NS, "function", "gen")
    axes = {"x": [1, 0, 0], "y": [0, 1, 0], "z": [0, 0, 1]}
    objs = [f"sm.g{a}{i}" for a in axes for i in range(GRAPPLE_BITS)]
    write(os.path.join(fn, "grapple_load.mcfunction"),
          HEADER + "# Anzuelo del Abismo: los bits del empuje del gancho (gen/grapple_bits)\n"
          + "".join(f"scoreboard objectives add {o} dummy\n" for o in objs))
    write(os.path.join(fn, "grapple_uninstall.mcfunction"),
          HEADER + "".join(f"scoreboard objectives remove {o}\n" for o in objs))
    write(os.path.join(fn, "grapple_clear.mcfunction"),
          HEADER + "# Interno: borra el empuje pendiente de @s (ya lo dio el encantamiento, o no llegó a darlo)\n"
          + "".join(f"scoreboard players set @s {o} 0\n" for o in objs) + "scoreboard players set @s sm.gp 0\n")
    bits = [HEADER, "# Interno: #lx, #ly, #lz = el empuje en coordenadas de la cámara (centésimas de bloque por tick).\n",
            "# Lo pasa a los bits de @s: cada eje es su signo por la suma de las potencias de 2 que lo forman.\n"]
    top = 2 ** GRAPPLE_BITS - 1
    for a in axes:
        bits += [f"scoreboard players operation #s sm.calc = #l{a} sm.calc\n",
                 "scoreboard players set #sg sm.calc 1\n",
                 "execute if score #s sm.calc matches ..-1 run scoreboard players set #sg sm.calc -1\n",
                 "scoreboard players operation #s sm.calc *= #sg sm.calc\n",
                 f"execute if score #s sm.calc matches {top + 1}.. run scoreboard players set #s sm.calc {top}\n"]
        for i in range(GRAPPLE_BITS):
            bits += [f"scoreboard players operation @s sm.g{a}{i} = #s sm.calc\n",
                     f"scoreboard players operation @s sm.g{a}{i} %= #2 sm.calc\n",
                     f"scoreboard players operation @s sm.g{a}{i} *= #sg sm.calc\n",
                     "scoreboard players operation #s sm.calc /= #2 sm.calc\n"]
    write(os.path.join(fn, "grapple_bits.mcfunction"), "".join(bits))
    entries = []
    for a, d in axes.items():
        for i in range(GRAPPLE_BITS):
            for sign in (1, -1):
                entries.append({
                    "effect": {"type": "minecraft:apply_impulse", "direction": [float(sign * v) for v in d],
                               "coordinate_scale": [1.0, 1.0, 1.0], "magnitude": round(0.01 * 2 ** i, 2)},
                    "requirements": {"type": "minecraft:entity_scores", "entity": "this", "scores": {f"sm.g{a}{i}": sign}},
                })
    # Al final, ya sumados todos los bits, se borran (así el empuje se da una sola vez)
    entries.append({"effect": {"type": "minecraft:run_function", "function": f"{NS}:gen/grapple_clear"},
                    "requirements": {"type": "minecraft:entity_scores", "entity": "this", "scores": {"sm.gp": {"min": 1}}}})
    enchantment = {
        "description": {"text": "Gancho"},
        "supported_items": "minecraft:fishing_rod",
        "weight": 1,
        "max_level": 1,
        "min_cost": {"base": 1, "per_level_above_first": 0},
        "max_cost": {"base": 1, "per_level_above_first": 0},
        "anvil_cost": 8,
        "slots": ["hand"],
        "effects": {"minecraft:tick": entries},
    }
    write(os.path.join("data", NS, "enchantment", "grapple.json"), json.dumps(enchantment, indent=2) + "\n")
    print(f"gancho: {len(entries) - 1} empujes")


def reward_pred(r):
    return REWARD_PRED.get(r, f'*[minecraft:custom_data~{{{NS}:"{r}"}}]')


def generate_platinum():
    fn = os.path.join("data", NS, "function", "gen")
    hitos = registry()
    others = [m for m, _ in hitos if m != PLATINUM]
    # Cuántos hitos obtuvo {u} (todos menos el de platino), en #n
    write(
        os.path.join(fn, "platinum.mcfunction"),
        HEADER + "# Interno: {u}. Cuántos de los otros hitos obtuvo, en #n\nscoreboard players set #n sm.calc 0\n"
        + "".join(f"$execute if data storage {NS}:claimed {m}[{{u:$(u)}}] run scoreboard players add #n sm.calc 1\n" for m in others),
    )
    write(os.path.join(fn, "platinum_load.mcfunction"),
          HEADER + "# Meta del hito de platino: todos los demás hitos\n"
          + f"scoreboard players set #plat_goal sm.calc {len(others)}\n")
    # ¿Tiene @s la recompensa r encima? (inventario, armadura y segunda mano)
    for m, r in hitos:
        pr = reward_pred(r)
        write(
            os.path.join(fn, "reward_has", f"{r}.mcfunction"),
            HEADER + f"# Interno: 1 si @s tiene encima la recompensa del hito {m}\n"
            + "".join(f"execute if items entity @s {s} {pr} run return 1\n" for s in ("container.*", "armor.*", "weapon.offhand"))
            + "return fail\n",
        )
        write(os.path.join(fn, "reward_ender", f"{r}.mcfunction"),
              HEADER + f"# Interno: 1 si @s tiene en el cofre de ender la recompensa del hito {m}\n"
              + f"execute if items entity @s enderchest.* {pr} run return 1\nreturn fail\n")
    # Cada tick, para quien no está exento: los objetos de hitos que no obtuvo salen de su inventario
    write(
        os.path.join(fn, "guard.mcfunction"),
        HEADER + "# Interno: @s no está exento (milestone/guard). Revisa cada objeto de hito que tenga encima.\n"
        + "".join(f"execute if function {NS}:gen/reward_has/{r} run function {NS}:guard/check "
                  + "{m:\"" + m + "\",p:'" + reward_pred(r) + "'}\n" for m, r in hitos),
    )
    # Todos los espacios donde puede estar (para sacarlo de uno en uno)
    slots = [f"container.{i}" for i in range(36)] + ["armor.head", "armor.chest", "armor.legs", "armor.feet", "weapon.offhand"]
    write(
        os.path.join(fn, "guard_eject.mcfunction"),
        HEADER + "# Interno: {p}. Saca de @s todo lo que coincide con p\n"
        + "".join(f'$execute if items entity @s {s} $(p) run function {NS}:guard/drop {{s:"{s}"}}\n' for s in slots),
    )
    print(f"platino: {len(others)} hitos, {len(hitos)} recompensas vigiladas")


generate_stats()
generate_platinum()
generate_death()
generate_loot()
generate_ores()
generate_forge()
generate_ore_marks()
generate_food()
generate_explore()
generate_chorus()
generate_relore()
generate_cd_mark()
generate_clock()
generate_harvest()
generate_hurt()
generate_dash()
generate_grapple()
generate_stone()
generate_soil()
generate_deep()
generate_logs()
generate_redstone()
generate_debris()
generate("", sorted(MOBS))
print(f"arco: {len(MOBS)} mobs")
