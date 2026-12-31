# add x25, x25, x19
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x25",b:"x19"}
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 3784
return 1
