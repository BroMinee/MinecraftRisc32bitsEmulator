# addi x11, x13, 3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},3]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:3}
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 568
return 1
