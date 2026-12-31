# addi x8, x8, -1120
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},-1120]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x8",imm:-1120}
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 588
return 1
