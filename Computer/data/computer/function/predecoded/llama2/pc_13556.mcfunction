# add x26, x8, x22
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x8",b:"x22"}
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 13560
return 1
