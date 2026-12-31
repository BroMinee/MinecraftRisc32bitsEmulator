# lhu x14, -1052(x10)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-1052]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x10",imm:-1052}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1080
return 1
