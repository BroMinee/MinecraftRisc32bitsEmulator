# sub x5, x3, x3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x3",b:"x3"}
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 20
return 1
