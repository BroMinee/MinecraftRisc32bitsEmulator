# bgeu x24, x15, 712
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 10656
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11364
return 1
