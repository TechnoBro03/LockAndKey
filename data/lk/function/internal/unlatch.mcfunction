# @s = a lock coming off, at its block.
execute unless entity @s[tag=lock.door] run return 0

# powered=false is what a freshly placed door has, so the next block update follows the signal.
execute if block ~ ~ ~ #minecraft:doors[powered=true,open=true] run function lk:internal/state/write {open:"true",powered:"false"}
execute if block ~ ~ ~ #minecraft:doors[powered=true,open=false] run function lk:internal/state/write {open:"false",powered:"false"}
