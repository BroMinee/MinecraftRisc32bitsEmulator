# sub x18, x18, x24
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x18",b:"x24"}
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 4420
return 1
