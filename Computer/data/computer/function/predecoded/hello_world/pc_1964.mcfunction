# addi x20, x20, 7
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},7]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x20",imm:7}
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 1968
return 1
