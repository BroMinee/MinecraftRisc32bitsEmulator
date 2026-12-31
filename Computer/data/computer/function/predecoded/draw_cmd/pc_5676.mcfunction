# add x27, x27, x30
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x27",b:"x30"}
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 5680
return 1
