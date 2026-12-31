# flw f14, 1404(x8)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},1404]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:1404}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1456
return 1
