# 8 instructions, from pc 1684 to 1712
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# flw f14, 0(x15)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f15, 0(x14)
data modify storage computer:cpu pc set value 1688
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f13, f14, f10
data modify storage computer:cpu pc set value 1692
data modify storage computer:cpu f13 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}]}
execute if data storage computer:cpu {f13:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f10",c:"f10",rd:"f13"}
execute if score error stats matches 1.. run return 1
# fmul.s f14, f14, f23
data modify storage computer:cpu pc set value 1696
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f23"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f23",c:"f23",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmsub f23, f15, f23, f13
data modify storage computer:cpu pc set value 1700
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f23"}]},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmsub",a:"f15",b:"f23",c:"f13",rd:"f23"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
# fmadd f15, f15, f10, f14
data modify storage computer:cpu pc set value 1704
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f10",c:"f14",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fsw f23, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu f23
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1712,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1712,rest:1}
# fsw f15, 0(x15)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 1716
return 1
