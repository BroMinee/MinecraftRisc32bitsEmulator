# addi x30, x14, 1772
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},1772]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:1772}
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 3396
return 1
