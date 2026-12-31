# sub x12, x30, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x30",b:"x10"}
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 1528
return 1
