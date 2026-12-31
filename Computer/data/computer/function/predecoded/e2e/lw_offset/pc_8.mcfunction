# lw x3, -4(x1)
data modify storage computer:alu a set from storage computer:cpu x1
data modify storage computer:alu b set value -4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
