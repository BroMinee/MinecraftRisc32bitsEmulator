# add x14, x14, x29
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x14",b:"x29"}
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 7544
return 1
