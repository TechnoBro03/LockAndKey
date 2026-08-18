# @s = claiming player, at the center of the block being locked. Once per block.
execute if entity @e[type=interaction,tag=lock.lock,distance=..0.6] run return 0

execute if block ~ ~ ~ #minecraft:doors run summon interaction ~ ~ ~ {Tags:["lock.lock","lock.door"],width:1.02f,height:2.02f,response:1b}
execute if block ~ ~ ~ #lk:chests run summon interaction ~ ~ ~ {Tags:["lock.lock","lock.chest"],width:1.02f,height:1.02f,response:1b}
execute unless entity @e[type=interaction,tag=lock.lock,distance=..0.1] run return 0

# The key's identity lives on a marker, not on the lock. A named interaction entity would display a nameplate.
kill @e[type=marker,tag=lock.name,distance=..0.1]
summon marker ~ ~ ~ {Tags:["lock.name"]}
data modify entity @e[type=marker,tag=lock.name,distance=..0.1,limit=1] data set from storage lk:cmp key

# The lock reads the door as it stands.
execute if block ~ ~ ~ #minecraft:doors[open=true] run tag @e[type=interaction,tag=lock.lock,distance=..0.1] add lock.open
