# @s = a lock, at the centre of its block (lower half, for a door). Everything a lock does happens here.
execute if entity @s[tag=lock.dead] run return 0

# The block is gone, or is no longer the kind of block this lock was hung on
execute if entity @s[tag=lock.door] unless block ~ ~ ~ #minecraft:doors run return run tag @s add lock.dead
execute if entity @s[tag=lock.chest] unless block ~ ~ ~ #lk:chests run return run tag @s add lock.dead

# Powered is held OPPOSITE of open. This prevents a door from being opened/closed by redstone while locked.
execute if entity @s[tag=lock.door,tag=lock.open] unless block ~ ~ ~ #minecraft:doors[open=true,powered=false] run function lk:internal/state/write {open:"true",powered:"false"}
execute if entity @s[tag=lock.door,tag=!lock.open] unless block ~ ~ ~ #minecraft:doors[open=false,powered=true] run function lk:internal/state/write {open:"false",powered:"true"}

# An interaction entity records the last right-click and last left-click separately
execute if data entity @s interaction run function lk:internal/on_use
execute if data entity @s attack run function lk:internal/on_attack
