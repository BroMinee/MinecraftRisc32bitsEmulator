# addi x7, x6, 7
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},7]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x6",imm:7}
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 28
return 1
