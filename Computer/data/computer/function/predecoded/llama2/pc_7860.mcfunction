# add x26, x27, x18
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x27",b:"x18"}
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 7864
return 1
