# @s = a lock whose clicker is holding its key. The key was never consumed, so there is nothing to hand back.
tag @s add lock.dead

# Either half of a double chest opens the same inventory, so both halves come off together
execute if entity @s[tag=lock.chest] run function lk:internal/twin {fn:"lk:internal/twin_kill"}

# Unlatch the door
function lk:internal/unlatch

playsound minecraft:block.copper_bulb.turn_on block @a[distance=..16] ~ ~ ~ 1 1.2
execute if entity @s[tag=lock.door] run title @a[tag=lock.clicker] actionbar {"text":"Door is unlocked!","color":"green"}
execute if entity @s[tag=lock.chest] run title @a[tag=lock.clicker] actionbar {"text":"Chest is unlocked!","color":"green"}
