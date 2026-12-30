# Inputs: computer:alu a, computer:alu b
# Outputs: computer:alu result
# public static int compareUnsigned(int a, int b) {

execute store result score _ua alu run data get storage computer:alu a
execute store result score _ub alu run data get storage computer:alu b
data modify storage computer:alu result set value 0
# a >= 0 > b: b >= 2^31 unsigned, so a < b
execute if score _ua alu matches 0.. if score _ub alu matches ..-1 run return run data modify storage computer:alu result set value -1
# a < 0 <= b: a >= 2^31 unsigned, so a > b
execute if score _ua alu matches ..-1 if score _ub alu matches 0.. run return run data modify storage computer:alu result set value 1
# same sign: the signed order is the unsigned order
execute if score _ua alu < _ub alu run return run data modify storage computer:alu result set value -1
execute if score _ua alu > _ub alu run data modify storage computer:alu result set value 1
