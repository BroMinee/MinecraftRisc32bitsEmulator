# sb x15, -1049(x13)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},-1049]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:-1049}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1060
return 1
