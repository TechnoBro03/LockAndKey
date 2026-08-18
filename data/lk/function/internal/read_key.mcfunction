# @s = a player. Copies the key in hand to storage lk:key item, and its identity (owner UUID as o0-o3, name as n) to storage lk:cmp key.
data modify storage lk:cmp key set value {o0:0,o1:0,o2:0,o3:0,n:""}

# Only lock/unlock if the player is sneaking.
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{flags:{is_sneaking:false}}} run return 0

data modify storage lk:key item set value {}
execute store result storage lk:key slot int 1 run data get entity @s SelectedItemSlot
function lk:internal/read_hand with storage lk:key

# A UUID cannot be passed to a macro, so store the four int components separately.
execute store result storage lk:cmp key.o0 int 1 run data get storage lk:key item.components."minecraft:custom_data".owner[0]
execute store result storage lk:cmp key.o1 int 1 run data get storage lk:key item.components."minecraft:custom_data".owner[1]
execute store result storage lk:cmp key.o2 int 1 run data get storage lk:key item.components."minecraft:custom_data".owner[2]
execute store result storage lk:cmp key.o3 int 1 run data get storage lk:key item.components."minecraft:custom_data".owner[3]

data modify storage lk:cmp key.n set from storage lk:key item.components."minecraft:custom_name"
