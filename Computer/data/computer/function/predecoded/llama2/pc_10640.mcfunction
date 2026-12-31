# addi x19, x12, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x12",imm:-1}
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 10644
return 1
