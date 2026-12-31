# sub x19, x22, x19
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x22",b:"x19"}
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 1200
return 1
