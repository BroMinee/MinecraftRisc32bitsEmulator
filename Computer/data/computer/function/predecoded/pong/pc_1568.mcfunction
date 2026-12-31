# sh x12, -1086(x19)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},-1086]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x19",imm:-1086}
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1572
return 1
