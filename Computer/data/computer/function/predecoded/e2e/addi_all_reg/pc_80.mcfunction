# addi x21, x20, 21
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},21]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x20",imm:21}
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 84
return 1
