# Macro source: storage lk:key, holding the player's selected slot number in slot.
$data modify storage lk:key item set from entity @s Inventory[{Slot:$(slot)b}]
