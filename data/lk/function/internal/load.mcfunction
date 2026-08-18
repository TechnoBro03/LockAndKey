# Runs on datapack load / reload

# lk_ray. On a player, steps left in the raycast that finds the block they clicked
scoreboard objectives add lk_ray dummy

# These tags should not live outside a click event
tag @a remove lock.clicker
tag @a remove lock.match
