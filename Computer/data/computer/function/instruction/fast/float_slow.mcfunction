# Float operation of pre-decoded code whose result is 0.0f: a true zero, or a compute that failed (inf/NaN).
# Runs instruction/<op> on the registers, which gives the same result or prints the same error.
# Input:  op (instruction name), a, b, c (register names, e.g. "f1"), rd (e.g. "f5"), as macro arguments
# Output: computer:alu result
# Update: computer:cpu <rd> (unless the instruction errors)
$data modify storage computer:cpu rs1_val set from storage computer:cpu $(a)
$data modify storage computer:cpu rs2_val set from storage computer:cpu $(b)
$data modify storage computer:cpu rs3_val set from storage computer:cpu $(c)
$function computer:instruction/$(op)
execute if score error stats matches 1.. run return 0
$data modify storage computer:cpu $(rd) set from storage computer:alu result
