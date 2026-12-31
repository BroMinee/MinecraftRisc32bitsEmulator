# add x27, x27, x31
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x27",b:"x31"}
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 7456
return 1
