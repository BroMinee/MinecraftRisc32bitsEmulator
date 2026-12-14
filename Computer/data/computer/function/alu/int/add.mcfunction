# Inputs: computer:alu a, computer:alu b
# Outputs: computer:alu result
# public static int add(int a, int b) {

##!execute store result storage computer:alu result int 1 run compute-java add computer:alu a computer:alu b
##!return 0

# Fast path: plain a + b. The number provider fails (_ok = 0) only on int32 overflow;
# multi-input add accumulates without intermediate range checks, only the final value is checked.
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer computer:alu/add_fast
# Slow path (rare): wrap the result around 2^32
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow
