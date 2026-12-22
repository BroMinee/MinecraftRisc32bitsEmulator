# mul x30, x24, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 2752
return 1
