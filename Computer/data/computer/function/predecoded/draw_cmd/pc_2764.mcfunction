# sub x11, x11, x30
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x11",b:"x30"}
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 2768
return 1
