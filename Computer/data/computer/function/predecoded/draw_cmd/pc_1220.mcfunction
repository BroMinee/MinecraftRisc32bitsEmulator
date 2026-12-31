# addi x31, x31, -18
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},-18]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x31",imm:-18}
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 1224
return 1
