# @s = a player about to lock with an unsigned key. Keys are signed here on first use and nowhere else.
data modify storage lk:key s set from entity @s UUID

# item modify rewrites the slot in place.
item modify entity @s weapon.mainhand lk:sign

# Read back the signed key into storage.
function lk:internal/read_key
