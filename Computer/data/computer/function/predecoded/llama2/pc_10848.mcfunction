# sub x30, x27, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x27",b:"x12"}
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 10852
return 1
