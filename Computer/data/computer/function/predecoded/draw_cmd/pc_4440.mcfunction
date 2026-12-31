# sub x20, x26, x9
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x26",b:"x9"}
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 4444
return 1
