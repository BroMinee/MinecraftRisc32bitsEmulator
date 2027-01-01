# sub x15, x0, x25
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":0,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x0",b:"x25"}
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 13624
return 1
