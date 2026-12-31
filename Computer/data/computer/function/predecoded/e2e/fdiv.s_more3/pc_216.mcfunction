# addi x1, x1, -1812
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1812]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1812}
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 220
return 1
