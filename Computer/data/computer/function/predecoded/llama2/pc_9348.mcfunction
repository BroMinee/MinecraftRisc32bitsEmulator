# sw x16, 0(x27)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 9352
return 1
