# addi x24, x24, -1772
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},-1772]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x24",imm:-1772}
data modify storage computer:cpu x24 set from storage computer:alu result
data modify storage computer:cpu pc set value 1704
return 1
