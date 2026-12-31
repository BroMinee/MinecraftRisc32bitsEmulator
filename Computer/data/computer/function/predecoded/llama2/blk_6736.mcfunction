# 13 instructions, from pc 6736 to 6784
execute unless score _n_cycles Time matches 13.. run return fail
scoreboard players remove _n_cycles Time 13
scoreboard players add cycle stats 13
scoreboard players add pc_predecoded_hit alu 13
# sw x8, 140(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},140]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:140}
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6740,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6740,rest:12}
# sw x9, 136(x2)
data modify storage computer:cpu pc set value 6740
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},136]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:136}
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6744,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6744,rest:11}
# sw x18, 132(x2)
data modify storage computer:cpu pc set value 6744
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},132]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:132}
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6748,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6748,rest:10}
# sw x19, 128(x2)
data modify storage computer:cpu pc set value 6748
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},128]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:128}
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6752,rest:9}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6752,rest:9}
# sw x20, 124(x2)
data modify storage computer:cpu pc set value 6752
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},124]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:124}
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6756,rest:8}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6756,rest:8}
# sw x21, 120(x2)
data modify storage computer:cpu pc set value 6756
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},120]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:120}
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6760,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6760,rest:7}
# sw x22, 116(x2)
data modify storage computer:cpu pc set value 6760
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},116]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:116}
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6764,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6764,rest:6}
# sw x23, 112(x2)
data modify storage computer:cpu pc set value 6764
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},112]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:112}
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6768,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6768,rest:5}
# sw x24, 108(x2)
data modify storage computer:cpu pc set value 6768
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},108]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:108}
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6772,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6772,rest:4}
# sw x25, 104(x2)
data modify storage computer:cpu pc set value 6772
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},104]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:104}
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6776,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6776,rest:3}
# sw x26, 100(x2)
data modify storage computer:cpu pc set value 6776
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},100]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:100}
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6780,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6780,rest:2}
# sw x27, 96(x2)
data modify storage computer:cpu pc set value 6780
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},96]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:96}
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6784,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6784,rest:1}
# jal x0, -792
data modify storage computer:cpu pc set value 5992
return 1
