# addi x29, x28, 29
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},29]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x28",imm:29}
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 116
return 1
