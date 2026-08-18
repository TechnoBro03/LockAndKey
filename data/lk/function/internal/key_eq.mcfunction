# Macro source: a lock's name marker data. Tags the clicker lock.match if the key in hand is that same key.

# Two strings cannot be compared directly, so we use this macro to compare.
$execute if data storage lk:cmp {key:{o0:$(o0),o1:$(o1),o2:$(o2),o3:$(o3),n:"$(n)"}} run tag @p[tag=lock.clicker] add lock.match
