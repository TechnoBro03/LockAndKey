# @s = a lock that was right-clicked. 'on target' resolves the recorded player.
execute on target run tag @s add lock.clicker
execute unless entity @a[tag=lock.clicker] run return run data remove entity @s interaction

# Read the clickers key in hand, and compare it to the lock's key. If they match, tag the clicker lock.match.
tag @a remove lock.match
execute as @a[tag=lock.clicker] run function lk:internal/read_key
function lk:internal/key_eq with entity @e[type=marker,tag=lock.name,distance=..0.3,limit=1] data

execute if entity @a[tag=lock.clicker,tag=lock.match] run function lk:internal/unlock
execute unless entity @a[tag=lock.clicker,tag=lock.match] run function lk:internal/deny

tag @a remove lock.clicker
tag @a remove lock.match
data remove entity @s interaction
