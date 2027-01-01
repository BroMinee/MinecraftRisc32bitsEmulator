# sub x14, x0, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":0,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x0",b:"x10"}
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 14860
return 1
