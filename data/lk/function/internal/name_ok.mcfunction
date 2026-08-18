# Macro source: storage lk:cmp key. Returns 1 if that key's name can be locked with, and fails otherwise.

# The match is against the key's own name, so what is really being tested is whether the macro parses
$execute if data storage lk:cmp {key:{n:"$(n)"}} run return 1
return 0
