# lw x14, 768(x23)
data modify storage computer:alu a set from storage computer:cpu x23
data modify storage computer:alu b set value 768
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 440
return 1
