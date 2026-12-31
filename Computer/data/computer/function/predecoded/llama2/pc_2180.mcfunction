# add x21, x21, x25
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x21",b:"x25"}
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 2184
return 1
