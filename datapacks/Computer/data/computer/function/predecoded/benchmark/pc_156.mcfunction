# lb x13, 6(x31)
data modify storage computer:alu a set from storage computer:cpu x31
data modify storage computer:alu b set value 6
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 160
return 1
