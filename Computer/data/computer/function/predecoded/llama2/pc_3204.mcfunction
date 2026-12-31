# add x16, x16, x17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x16",b:"x17"}
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 3208
return 1
