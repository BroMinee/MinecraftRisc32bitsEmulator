# add x13, x26, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x26",b:"x14"}
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 11040
return 1
