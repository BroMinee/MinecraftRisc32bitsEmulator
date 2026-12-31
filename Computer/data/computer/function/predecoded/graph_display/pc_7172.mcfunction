# addi x5, x12, 2
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},2]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x12",imm:2}
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 7176
return 1
