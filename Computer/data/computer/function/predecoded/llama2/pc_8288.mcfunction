# addi x28, x28, -128
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},-128]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x28",imm:-128}
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 8292
return 1
