# fsw f20, 620(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 620
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f20
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 76
return 1
