# _mem_addr = x[a] + imm after the fast path of pre-decoded code failed (int32 overflow)
# Input:  a (register name, e.g. "x5"), imm, as macro arguments; computer:cpu <a>
# Output: None
# Update: computer:cpu _mem_addr
$function computer:alu/int/addi_overflow_regs {a:"$(a)",imm:$(imm)}
data modify storage computer:cpu _mem_addr set from storage computer:alu result
