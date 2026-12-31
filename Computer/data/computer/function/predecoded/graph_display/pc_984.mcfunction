# add x29, x29, x28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x29",b:"x28"}
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 988
return 1
