# addi x11, x11, -1794
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},-1794]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:-1794}
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 940
return 1
