# addi x12, x12, 1888
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},1888]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x12",imm:1888}
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 2856
return 1
