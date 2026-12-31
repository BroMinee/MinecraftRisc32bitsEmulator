# add x7, x7, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x7"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x7",b:"x15"}
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 2196
return 1
