# add x6, x6, x20
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x6",b:"x20"}
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 3736
return 1
