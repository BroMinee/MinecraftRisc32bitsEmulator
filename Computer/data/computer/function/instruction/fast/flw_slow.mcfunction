# flw of pre-decoded code whose RAM cell has no float_value: runs instruction/flw, then leaves the block
# (the rest of the block is given back to the counters, as after a store), or stops at this instruction on error
# Input:  pc (this instruction), next (pc + 4), rd (e.g. "f5"), rest (instructions of the block after it), as macro arguments
# Output: 1
# Update: computer:cpu <rd>, computer:cpu pc
function computer:instruction/flw
$execute if score error stats matches 1.. run data modify storage computer:cpu pc set value $(pc)
execute if score error stats matches 1.. run return 1
$data modify storage computer:cpu $(rd) set from storage computer:alu result
$return run function computer:cycle/__internal/block_exit {pc:$(next),rest:$(rest)}
