# flw f22, 1464(x27)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},1464]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x27",imm:1464}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f22 set from storage computer:alu result
data modify storage computer:cpu pc set value 2536
return 1
