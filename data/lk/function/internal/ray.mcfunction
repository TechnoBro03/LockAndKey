# @s = the clicking player. Cast a ray until it hits a lockable block.

# Execute at the doors lower block
execute if block ~ ~ ~ #minecraft:doors[half=upper] positioned ~ ~-1 ~ align xyz positioned ~0.5 ~ ~0.5 run return run function lk:internal/place_at
execute if block ~ ~ ~ #minecraft:doors[half=lower] align xyz positioned ~0.5 ~ ~0.5 run return run function lk:internal/place_at
execute if block ~ ~ ~ #lk:chests align xyz positioned ~0.5 ~ ~0.5 run return run function lk:internal/place_at

# Continue stepping the ray
execute if score @s lk_ray matches ..0 run return 0
scoreboard players remove @s lk_ray 1
execute positioned ^ ^ ^0.2 run function lk:internal/ray
