# sub x15, x23, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x23",b:"x14"}
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 4396
return 1
