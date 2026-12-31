# addi x30, x30, 8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},8]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x30",imm:8}
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 3684
return 1
