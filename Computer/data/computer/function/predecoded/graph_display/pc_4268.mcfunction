# sb x11, -947(x27)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},-947]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x27",imm:-947}
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 4272
return 1
