# sub x31, x12, x17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x12",b:"x17"}
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 14560
return 1
