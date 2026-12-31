# addi x2, x2, -263
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-263]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-263}
data modify storage computer:cpu x2 set from storage computer:alu result
data modify storage computer:cpu pc set value 344
return 1
