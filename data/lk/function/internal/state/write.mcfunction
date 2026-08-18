# Macro args: open, powered. At a door's lower half; writes both halves. Only called when the state differs.

# No command reads a block state back, so the door has to be reassembled before it can be written
$data modify storage lk:door props set value {id:"",facing:"north",hinge:"left",open:"$(open)",powered:"$(powered)"}

# The id comes off the door's own drop
tag @e[type=item,distance=..0.5] add lock.notmine
loot spawn ~ ~ ~ mine ~ ~ ~ minecraft:netherite_pickaxe
data modify storage lk:door props.id set from entity @e[type=item,tag=!lock.notmine,distance=..0.5,limit=1] Item.id
kill @e[type=item,tag=!lock.notmine,distance=..0.5]
tag @e[type=item,distance=..0.5] remove lock.notmine

# A door that drops nothing has no readable id, give up rather than guess.
execute if data storage lk:door props{id:""} run return 0

# facing and hinge read off the block
execute if block ~ ~ ~ #minecraft:doors[facing=south] run data modify storage lk:door props.facing set value "south"
execute if block ~ ~ ~ #minecraft:doors[facing=east] run data modify storage lk:door props.facing set value "east"
execute if block ~ ~ ~ #minecraft:doors[facing=west] run data modify storage lk:door props.facing set value "west"
execute if block ~ ~ ~ #minecraft:doors[hinge=right] run data modify storage lk:door props.hinge set value "right"

function lk:internal/state/apply with storage lk:door props
