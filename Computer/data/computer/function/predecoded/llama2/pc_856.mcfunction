# sw x26, 848(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 848
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 860
return 1
