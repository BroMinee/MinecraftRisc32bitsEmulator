# addi x10, x15, -48
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-48]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:-48}
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 10208
return 1
