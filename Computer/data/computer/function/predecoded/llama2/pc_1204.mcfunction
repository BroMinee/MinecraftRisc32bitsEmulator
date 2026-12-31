# fsw f15, 0(x24)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 1208
return 1
