# sb x0, -1050(x16)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},-1050]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x16",imm:-1050}
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 244
return 1
