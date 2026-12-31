# addi x28, x27, 28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},28]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x27",imm:28}
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 112
return 1
