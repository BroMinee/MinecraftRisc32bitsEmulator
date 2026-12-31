# addi x23, x22, 23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},23]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x22",imm:23}
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 92
return 1
