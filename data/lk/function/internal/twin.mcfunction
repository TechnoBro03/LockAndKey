# Macro args: fn - the function to run at the other half. Positioned at a chest; runs fn at its twin, if any.

# Vanilla pairs halves by facing
$execute if block ~ ~ ~ #lk:chests[facing=north,type=left] positioned ~1 ~ ~ run function $(fn)
$execute if block ~ ~ ~ #lk:chests[facing=north,type=right] positioned ~-1 ~ ~ run function $(fn)
$execute if block ~ ~ ~ #lk:chests[facing=south,type=left] positioned ~-1 ~ ~ run function $(fn)
$execute if block ~ ~ ~ #lk:chests[facing=south,type=right] positioned ~1 ~ ~ run function $(fn)
$execute if block ~ ~ ~ #lk:chests[facing=east,type=left] positioned ~ ~ ~1 run function $(fn)
$execute if block ~ ~ ~ #lk:chests[facing=east,type=right] positioned ~ ~ ~-1 run function $(fn)
$execute if block ~ ~ ~ #lk:chests[facing=west,type=left] positioned ~ ~ ~-1 run function $(fn)
$execute if block ~ ~ ~ #lk:chests[facing=west,type=right] positioned ~ ~ ~1 run function $(fn)
