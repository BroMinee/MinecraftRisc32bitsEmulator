# fsw f13, 0(x10)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 1672
return 1
