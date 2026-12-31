# addi x22, x27, 8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},8]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x27",imm:8}
data modify storage computer:cpu x22 set from storage computer:alu result
data modify storage computer:cpu pc set value 1732
return 1
