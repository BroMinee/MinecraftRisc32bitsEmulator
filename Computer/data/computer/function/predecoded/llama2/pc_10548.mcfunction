# sub x10, x10, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x10",b:"x15"}
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 10552
return 1
