# fsw f21, 856(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},856]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:856}
data modify storage computer:cpu rs2_val set from storage computer:cpu f21
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 1076
return 1
