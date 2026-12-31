# 21 instructions, from pc 3916 to 3996
execute unless score _n_cycles Time matches 21.. run return fail
scoreboard players remove _n_cycles Time 21
scoreboard players add cycle stats 21
scoreboard players add pc_predecoded_hit alu 21
# lw x9, 884(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 884
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# lw x19, 876(x2)
data modify storage computer:cpu pc set value 3920
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 876
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
# lw x21, 868(x2)
data modify storage computer:cpu pc set value 3924
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 868
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
# lw x22, 864(x2)
data modify storage computer:cpu pc set value 3928
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 864
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x22 set from storage computer:alu result
# lw x23, 860(x2)
data modify storage computer:cpu pc set value 3932
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 860
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
# lw x24, 856(x2)
data modify storage computer:cpu pc set value 3936
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 856
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x24 set from storage computer:alu result
# lw x25, 852(x2)
data modify storage computer:cpu pc set value 3940
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 852
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x25 set from storage computer:alu result
# lw x26, 848(x2)
data modify storage computer:cpu pc set value 3944
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 848
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x26 set from storage computer:alu result
# lw x27, 844(x2)
data modify storage computer:cpu pc set value 3948
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 844
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x27 set from storage computer:alu result
# flw f8, 828(x2)
data modify storage computer:cpu pc set value 3952
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 828
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# flw f9, 824(x2)
data modify storage computer:cpu pc set value 3956
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 824
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# flw f18, 820(x2)
data modify storage computer:cpu pc set value 3960
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 820
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# flw f19, 816(x2)
data modify storage computer:cpu pc set value 3964
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 816
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# flw f20, 812(x2)
data modify storage computer:cpu pc set value 3968
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 812
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
# flw f21, 808(x2)
data modify storage computer:cpu pc set value 3972
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 808
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
# flw f22, 804(x2)
data modify storage computer:cpu pc set value 3976
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 804
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f22 set from storage computer:alu result
# flw f23, 800(x2)
data modify storage computer:cpu pc set value 3980
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 800
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
# flw f24, 796(x2)
data modify storage computer:cpu pc set value 3984
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 796
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
# flw f25, 792(x2)
data modify storage computer:cpu pc set value 3988
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 792
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f25 set from storage computer:alu result
# flw f26, 788(x2)
data modify storage computer:cpu pc set value 3992
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 788
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f26 set from storage computer:alu result
# flw f27, 784(x2)
data modify storage computer:cpu pc set value 3996
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 784
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f27 set from storage computer:alu result
data modify storage computer:cpu pc set value 4000
return 1
