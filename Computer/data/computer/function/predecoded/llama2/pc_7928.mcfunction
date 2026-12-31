# sw x15, 788(x14)
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value 788
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 7932
return 1
