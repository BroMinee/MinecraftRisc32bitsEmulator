# sb x31, -948(x26)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},-948]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x26",imm:-948}
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 404
return 1
