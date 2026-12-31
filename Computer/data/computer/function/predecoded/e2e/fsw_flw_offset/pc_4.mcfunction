# addi x1, x1, -662
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-662]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-662}
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 8
return 1
