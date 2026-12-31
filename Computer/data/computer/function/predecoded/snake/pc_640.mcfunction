# lhu x13, -1046(x18)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},-1046]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x18",imm:-1046}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 644
return 1
