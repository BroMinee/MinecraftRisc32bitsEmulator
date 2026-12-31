# addi x4, x3, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x3",imm:4}
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
