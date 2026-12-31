# addi x25, x5, -3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},-3]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x5",imm:-3}
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 5092
return 1
