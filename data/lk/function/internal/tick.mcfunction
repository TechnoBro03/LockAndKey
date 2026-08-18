# Run the lock_tick function for every interaction entity that is a lock.
execute as @e[type=interaction,tag=lock.lock] at @s run function lk:internal/lock_tick

# Remove any dead locks.
kill @e[type=interaction,tag=lock.dead]

# Remove any name markers that are not near a lock.
execute as @e[type=marker,tag=lock.name] at @s unless entity @e[type=interaction,tag=lock.lock,distance=..0.3] run kill @s
