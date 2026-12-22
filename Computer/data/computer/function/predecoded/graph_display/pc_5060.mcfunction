# lbu x5, -1(x30)
data modify storage computer:alu a set from storage computer:cpu x30
data modify storage computer:alu b set value -1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 5064
return 1
