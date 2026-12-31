# sub x4, x1, x2
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x1",b:"x2"}
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
