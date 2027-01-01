# add x23, x11, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x11",b:"x23"}
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 6772
return 1
