# Inputs: computer:alu a, computer:alu b
# Outputs: computer:alu result
# public static int sub(int a, int b) { return add(a, negate(b)); }

# Fast path: plain a - b. The number provider fails (_ok = 0) only on int32 overflow.
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer computer:alu/sub_fast
# Slow path (rare): wrap the result around 2^32
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow
