# Inputs: computer:alu a, computer:alu b (a + b overflowed int32, so a and b have the same sign)
# Outputs: computer:alu result
# Called by alu/int/add (and add_overflow_regs, from pre-decoded code) when the fast path failed.

execute store result score _a alu run data get storage computer:alu a
# a >= 0: positive overflow, result = a + b - 2^32 = a + b + MIN + MIN
execute if score _a alu matches 0.. run return run execute store result storage computer:alu result int 1 run compute default integer computer:alu/add_wrap_pos
# a < 0: negative overflow, result = a + b + 2^32 = a + b + MAX + MAX + 2
execute store result storage computer:alu result int 1 run compute default integer computer:alu/add_wrap_neg
