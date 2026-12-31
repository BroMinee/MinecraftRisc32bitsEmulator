# Leave a pre-decoded block after a store that asked for stdin or overwrote the code:
# the rest of the block is not run, and its instructions are given back to the counters
# Input:  pc (next instruction), rest (instructions of the block not run), as macro arguments
# Output: 1
# Update: computer:cpu pc, _n_cycles Time, cycle stats, pc_predecoded_hit alu
$data modify storage computer:cpu pc set value $(pc)
$scoreboard players add _n_cycles Time $(rest)
$scoreboard players remove cycle stats $(rest)
$scoreboard players remove pc_predecoded_hit alu $(rest)
return 1
