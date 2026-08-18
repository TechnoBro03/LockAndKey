# @s = a lock, clicked by somebody not holding its key
playsound minecraft:block.copper.place block @a[tag=lock.clicker] ~ ~ ~ 1 0.8
execute if entity @s[tag=lock.door] run title @a[tag=lock.clicker] actionbar {"text":"Door is locked!","color":"red"}
execute if entity @s[tag=lock.chest] run title @a[tag=lock.clicker] actionbar {"text":"Chest is locked!","color":"red"}
