# addi x14, x14, -2048
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-2048]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:-2048}
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 64
return 1
