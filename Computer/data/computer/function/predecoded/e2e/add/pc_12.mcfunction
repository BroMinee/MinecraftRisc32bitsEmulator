# add x3, x2, x1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x2",b:"x1"}
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
