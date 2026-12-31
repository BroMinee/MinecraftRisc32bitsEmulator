# flw f14, 36(x12)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},36]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x12",imm:36}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 6404
return 1
