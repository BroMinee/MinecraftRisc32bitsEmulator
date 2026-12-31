# add x31, x31, x19
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x31",b:"x19"}
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 1508
return 1
