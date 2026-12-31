# addi x17, x16, 17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},17]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x16",imm:17}
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 68
return 1
