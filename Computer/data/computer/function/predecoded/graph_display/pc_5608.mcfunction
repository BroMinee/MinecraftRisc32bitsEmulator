# addi x21, x19, 2
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},2]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x19",imm:2}
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 5612
return 1
