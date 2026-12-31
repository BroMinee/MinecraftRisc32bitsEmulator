# bgeu x18, x19, 596
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 10728
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11320
return 1
