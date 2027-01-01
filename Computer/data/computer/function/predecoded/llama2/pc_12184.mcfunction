# sub x30, x0, x30
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":0,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x0",b:"x30"}
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 12188
return 1
