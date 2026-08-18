# Macro source: storage lk:door props, holding a whole door. Positioned at its lower half.
$setblock ~ ~ ~ $(id)[half=lower,facing=$(facing),hinge=$(hinge),powered=$(powered),open=$(open)]
$setblock ~ ~1 ~ $(id)[half=upper,facing=$(facing),hinge=$(hinge),powered=$(powered),open=$(open)]
