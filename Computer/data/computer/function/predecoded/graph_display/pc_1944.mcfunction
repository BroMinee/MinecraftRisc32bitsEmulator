# flw f29, 1432(x26)
data modify storage computer:alu a set from storage computer:cpu x26
data modify storage computer:alu b set value 1432
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1948
return 1
