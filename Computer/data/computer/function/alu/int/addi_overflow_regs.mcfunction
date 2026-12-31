# x[a] + imm after the fast path of pre-decoded code failed (int32 overflow): alu/int/add_overflow on the register
# Input:  a (register name, e.g. "x5"), imm, as macro arguments; computer:cpu <a>
# Output: computer:alu result
$data modify storage computer:alu a set from storage computer:cpu $(a)
$data modify storage computer:alu b set value $(imm)
function computer:alu/int/add_overflow
