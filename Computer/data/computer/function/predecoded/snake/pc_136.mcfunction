# lbu x15, 520(x21)
data modify storage computer:alu a set from storage computer:cpu x21
data modify storage computer:alu b set value 520
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 140
return 1
