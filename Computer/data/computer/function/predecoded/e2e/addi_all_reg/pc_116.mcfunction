# addi x30, x29, 30
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},30]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x29",imm:30}
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 120
return 1
