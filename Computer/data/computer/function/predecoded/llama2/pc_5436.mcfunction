# flw f14, 1736(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},1736]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:1736}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 5440
return 1
