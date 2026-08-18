# @s = claiming player, at the centre of the block being locked (lower half, for a door).

# using_item fires every tick the click is held, so an existing lock makes this a no-op
execute if entity @e[type=interaction,tag=lock.lock,distance=..0.6] run return 0

function lk:internal/read_key
execute unless data storage lk:key item.components."minecraft:custom_data".lk run return 0

# A key's name gets built into a command, so an incorrect name is blocked here
execute store success storage lk:cmp ok byte 1 run function lk:internal/name_ok with storage lk:cmp key
execute if data storage lk:cmp {ok:0b} run return run title @s actionbar {"text":"That name cannot be used on a key.","color":"red"}

# An already-signed key is left as it is; sign reads the key back, so this checks the item itself
execute unless data storage lk:key item.components."minecraft:custom_data".owner run function lk:internal/sign
execute unless data storage lk:key item.components."minecraft:custom_data".owner run return run title @s actionbar {"text":"This key could not be signed.","color":"red"}

function lk:internal/attach

# Either half of a double chest opens the same inventory, so both halves get a lock
execute if block ~ ~ ~ #lk:chests run function lk:internal/twin {fn:"lk:internal/attach"}

playsound minecraft:block.copper_bulb.turn_off block @a[distance=..16] ~ ~ ~ 1 1
execute if block ~ ~ ~ #minecraft:doors run title @s actionbar {"text":"Door locked!","color":"green"}
execute if block ~ ~ ~ #lk:chests run title @s actionbar {"text":"Chest locked!","color":"green"}
