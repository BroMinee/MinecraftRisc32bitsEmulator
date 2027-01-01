# addi x18, x18, 40
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},40]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x18",imm:40}
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 7964
return 1
