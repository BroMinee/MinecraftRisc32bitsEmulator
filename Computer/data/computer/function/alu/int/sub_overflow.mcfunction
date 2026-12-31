# Inputs: computer:alu a, computer:alu b (a - b overflowed int32, so a and b have opposite signs)
# Outputs: computer:alu result
# Called by alu/int/sub (and sub_overflow_regs, from pre-decoded code) when the fast path failed.

execute store result score _a alu run data get storage computer:alu a
# a >= 0: positive overflow, result = a - b - 2^32 = (a + MIN) - (b + MAX + 1)
execute if score _a alu matches 0.. run return run execute store result storage computer:alu result int 1 run compute default integer computer:alu/sub_wrap_pos
# a < 0: negative overflow, result = a - b + 2^32 = (a + MAX + 1) - (b + MIN)
execute store result storage computer:alu result int 1 run compute default integer computer:alu/sub_wrap_neg
