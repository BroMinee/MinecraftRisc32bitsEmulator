# addi x14, x25, 768
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},768]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x25",imm:768}
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 520
return 1
