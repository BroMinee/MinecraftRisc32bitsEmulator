# 31 instructions, from pc 784 to 904
execute unless score _n_cycles Time matches 31.. run return fail
scoreboard players remove _n_cycles Time 31
scoreboard players add cycle stats 31
scoreboard players add pc_predecoded_hit alu 31
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# fsw f19, 816(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 816
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f19
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:792,rest:29}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:792,rest:29}
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f19, 1732(x14)
data modify storage computer:cpu pc set value 796
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value 1732
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# fsw f18, 820(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 820
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f18
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:808,rest:25}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:808,rest:25}
# fsw f21, 808(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 808
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f21
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:812,rest:24}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:812,rest:24}
# flw f18, 1740(x15)
data modify storage computer:cpu pc set value 812
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1740
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# flw f21, 1736(x14)
data modify storage computer:cpu pc set value 816
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value 1736
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
# sw x23, 860(x2)
data modify storage computer:cpu pc set value 820
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 860
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:824,rest:21}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:824,rest:21}
# addi x23, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# sw x9, 884(x2)
data modify storage computer:cpu pc set value 828
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 884
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:832,rest:19}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:832,rest:19}
# sw x19, 876(x2)
data modify storage computer:cpu pc set value 832
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 876
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:836,rest:18}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:836,rest:18}
# addi x9, x20, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# sw x21, 868(x2)
data modify storage computer:cpu pc set value 840
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 868
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:844,rest:16}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:844,rest:16}
# sw x22, 864(x2)
data modify storage computer:cpu pc set value 844
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 864
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:848,rest:15}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:848,rest:15}
# sw x24, 856(x2)
data modify storage computer:cpu pc set value 848
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 856
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:852,rest:14}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:852,rest:14}
# sw x25, 852(x2)
data modify storage computer:cpu pc set value 852
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 852
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:856,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:856,rest:13}
# sw x26, 848(x2)
data modify storage computer:cpu pc set value 856
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 848
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:860,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:860,rest:12}
# sw x27, 844(x2)
data modify storage computer:cpu pc set value 860
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 844
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:864,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:864,rest:11}
# fsw f8, 828(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 828
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:868,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:868,rest:10}
# fsw f9, 824(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 824
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f9
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:872,rest:9}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:872,rest:9}
# fsw f20, 812(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 812
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f20
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:876,rest:8}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:876,rest:8}
# fsw f22, 804(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 804
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f22
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:880,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:880,rest:7}
# fsw f23, 800(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 800
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f23
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:884,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:884,rest:6}
# fsw f24, 796(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 796
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f24
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:888,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:888,rest:5}
# fsw f25, 792(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 792
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f25
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:892,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:892,rest:4}
# fsw f26, 788(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 788
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f26
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:896,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:896,rest:3}
# fsw f27, 784(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 784
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f27
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:900,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:900,rest:2}
# sw x0, 20(x2)
data modify storage computer:cpu pc set value 900
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:904,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:904,rest:1}
# addi x20, x23, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 908
return 1
