# /function lk:uninstall

execute as @e[type=interaction,tag=lock.lock] at @s run function lk:internal/unlatch

kill @e[type=interaction,tag=lock.lock]
kill @e[type=marker,tag=lock.name]

tag @a remove lock.clicker
tag @a remove lock.match

advancement revoke @a only lk:use_item
advancement revoke @a only lk:recipes/key
recipe take @a lk:key

scoreboard objectives remove lk_ray

data remove storage lk:key item
data remove storage lk:key slot
data remove storage lk:key s
data remove storage lk:cmp key
data remove storage lk:cmp ok
data remove storage lk:door props

# Keys already crafted stay in inventories as ordinary trial keys
tellraw @a {"text":"[Lock & Key] Uninstalled. Remove the datapack and reload.","color":"gold"}
