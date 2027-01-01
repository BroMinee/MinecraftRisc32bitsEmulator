# add x15, x19, x27
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x19",b:"x27"}
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 2068
return 1
