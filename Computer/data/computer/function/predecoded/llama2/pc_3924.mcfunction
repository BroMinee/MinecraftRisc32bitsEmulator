# lw x21, 868(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 868
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 3928
return 1
