# Advancement reward: @s sneaked and right-clicked while holding a Lock Key.

advancement revoke @s only lk:use_item

# Find the block the player clicked on
scoreboard players set @s lk_ray 25
execute at @s anchored eyes positioned ^ ^ ^ run function lk:internal/ray
