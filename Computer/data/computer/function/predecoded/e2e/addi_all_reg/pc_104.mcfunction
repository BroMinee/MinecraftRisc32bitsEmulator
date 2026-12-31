# addi x27, x26, 27
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},27]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x26",imm:27}
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 108
return 1
