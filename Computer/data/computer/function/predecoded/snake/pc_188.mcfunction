# addi x9, x9, -1052
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},-1052]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x9",imm:-1052}
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 192
return 1
