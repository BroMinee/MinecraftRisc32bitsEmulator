# addi x22, x22, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x22",imm:-1}
data modify storage computer:cpu x22 set from storage computer:alu result
data modify storage computer:cpu pc set value 92
return 1
