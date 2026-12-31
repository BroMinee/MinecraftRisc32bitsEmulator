# flw f23, -1784(x15)
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value -1784
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
data modify storage computer:cpu pc set value 112
return 1
