# addi x13, x17, -572
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},-572]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x17",imm:-572}
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 1268
return 1
