# sub x3, x2, x1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x2",b:"x1"}
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
