# addi x13, x13, -1848
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},-1848]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:-1848}
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 4484
return 1
