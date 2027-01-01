# sub x15, x10, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x10",b:"x11"}
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 14480
return 1
