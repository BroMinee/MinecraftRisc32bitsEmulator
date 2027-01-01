# addi x15, x15, 772
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},772]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:772}
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 15228
return 1
