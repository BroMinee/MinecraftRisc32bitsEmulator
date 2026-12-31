# addi x15, x15, -9
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-9]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:-9}
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 3852
return 1
