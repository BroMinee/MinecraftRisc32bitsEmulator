# addi x6, x5, 6
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},6]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x5",imm:6}
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
