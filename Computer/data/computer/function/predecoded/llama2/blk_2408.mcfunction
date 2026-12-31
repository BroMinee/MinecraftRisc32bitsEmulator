# 4 instructions, from pc 2408 to 2420
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fdiv.s f14, f14, f27
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f27"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f27",c:"f27",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# sw x13, 8(x2)
data modify storage computer:cpu pc set value 2412
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2416,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2416,rest:2}
# fadd.s f10, f14, f19
data modify storage computer:cpu pc set value 2416
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}]}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f19",c:"f19",rd:"f10"}
execute if score error stats matches 1.. run return 1
# jal x1, 1904
data modify storage computer:cpu x1 set value 2424
data modify storage computer:cpu pc set value 4324
return 1
