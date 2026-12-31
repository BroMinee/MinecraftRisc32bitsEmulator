# x[a] + x[b] after the fast path of pre-decoded code failed (int32 overflow): alu/int/add_overflow on the registers
# Input:  a, b (register names, e.g. "x5"), as macro arguments; computer:cpu <a>, computer:cpu <b>
# Output: computer:alu result
$data modify storage computer:alu a set from storage computer:cpu $(a)
$data modify storage computer:alu b set from storage computer:cpu $(b)
function computer:alu/int/add_overflow
