# @s = a lock that was left-clicked.
execute on attacker run tag @s add lock.clicker
execute if entity @a[tag=lock.clicker] run function lk:internal/deny
tag @a remove lock.clicker

data remove entity @s attack
