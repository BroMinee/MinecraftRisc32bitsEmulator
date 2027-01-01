# addi x21, x21, 32
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},32]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x21",imm:32}
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 2324
return 1
