# mulhu x17, x15, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/mulhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 3252
return 1
