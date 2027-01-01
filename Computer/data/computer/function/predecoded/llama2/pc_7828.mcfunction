# addi x19, x25, 10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},10]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x25",imm:10}
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 7832
return 1
