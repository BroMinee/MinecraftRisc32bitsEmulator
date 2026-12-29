gamerule max_block_modifications 2147483647
gamerule max_command_sequence_length 2147483647

scoreboard objectives remove stats
scoreboard objectives remove alu
# Volontary excluded 'tests' because it's used for the testsuite
# scoreboard objectives remove tests

data modify storage computer:memory stdout_text set value ""
data modify storage computer:memory stdin_template set value '$(stdin_input)'


scoreboard objectives add stats dummy
scoreboard objectives add alu dummy
scoreboard objectives add tests dummy


scoreboard objectives setdisplay sidebar stats


scoreboard players set cycle stats 0
scoreboard players set read stats 0
scoreboard players set write stats 0
scoreboard players set error stats 0
scoreboard players set done stats 0
scoreboard players set screen_write stats 0
scoreboard players set debug stats 0

# Pre-decoded instructions: off until a program loader enables it (see predecode.py)
scoreboard players set predecoded alu 0
scoreboard players set pc_predecoded_hit alu 0
scoreboard players set pc_predecoded_miss alu 0

# Reset stdin control (0x0FFE_0600 = 268305920) to 0 = no stdin pending
data modify storage computer:ram_268305920 value set value 0

# Reset stdout control (0x0FFE_0500 = 268305664) to 0 = no stdout pending
data modify storage computer:ram_268305664 value set value 0

data modify storage computer:alu stack set value []
data modify storage computer:alu _temp set value 0

data modify storage computer:cpu pc set value 0
data modify storage computer:cpu increase_pc set value 1

data modify storage computer:cpu x0 set value 0
data modify storage computer:cpu x1 set value 0
data modify storage computer:cpu x2 set value 0
data modify storage computer:cpu x3 set value 0
data modify storage computer:cpu x4 set value 0
data modify storage computer:cpu x5 set value 0
data modify storage computer:cpu x6 set value 0
data modify storage computer:cpu x7 set value 0
data modify storage computer:cpu x8 set value 0
data modify storage computer:cpu x9 set value 0
data modify storage computer:cpu x10 set value 0
data modify storage computer:cpu x11 set value 0
data modify storage computer:cpu x12 set value 0
data modify storage computer:cpu x13 set value 0
data modify storage computer:cpu x14 set value 0
data modify storage computer:cpu x15 set value 0
data modify storage computer:cpu x16 set value 0
data modify storage computer:cpu x17 set value 0
data modify storage computer:cpu x18 set value 0
data modify storage computer:cpu x19 set value 0
data modify storage computer:cpu x20 set value 0
data modify storage computer:cpu x21 set value 0
data modify storage computer:cpu x22 set value 0
data modify storage computer:cpu x23 set value 0
data modify storage computer:cpu x24 set value 0
data modify storage computer:cpu x25 set value 0
data modify storage computer:cpu x26 set value 0
data modify storage computer:cpu x27 set value 0
data modify storage computer:cpu x28 set value 0
data modify storage computer:cpu x29 set value 0
data modify storage computer:cpu x30 set value 0
data modify storage computer:cpu x31 set value 0

data modify storage computer:cpu f0 set value 0.0f
data modify storage computer:cpu f1 set value 0.0f
data modify storage computer:cpu f2 set value 0.0f
data modify storage computer:cpu f3 set value 0.0f
data modify storage computer:cpu f4 set value 0.0f
data modify storage computer:cpu f5 set value 0.0f
data modify storage computer:cpu f6 set value 0.0f
data modify storage computer:cpu f7 set value 0.0f
data modify storage computer:cpu f8 set value 0.0f
data modify storage computer:cpu f9 set value 0.0f
data modify storage computer:cpu f10 set value 0.0f
data modify storage computer:cpu f11 set value 0.0f
data modify storage computer:cpu f12 set value 0.0f
data modify storage computer:cpu f13 set value 0.0f
data modify storage computer:cpu f14 set value 0.0f
data modify storage computer:cpu f15 set value 0.0f
data modify storage computer:cpu f16 set value 0.0f
data modify storage computer:cpu f17 set value 0.0f
data modify storage computer:cpu f18 set value 0.0f
data modify storage computer:cpu f19 set value 0.0f
data modify storage computer:cpu f20 set value 0.0f
data modify storage computer:cpu f21 set value 0.0f
data modify storage computer:cpu f22 set value 0.0f
data modify storage computer:cpu f23 set value 0.0f
data modify storage computer:cpu f24 set value 0.0f
data modify storage computer:cpu f25 set value 0.0f
data modify storage computer:cpu f26 set value 0.0f
data modify storage computer:cpu f27 set value 0.0f
data modify storage computer:cpu f28 set value 0.0f
data modify storage computer:cpu f29 set value 0.0f
data modify storage computer:cpu f30 set value 0.0f
data modify storage computer:cpu f31 set value 0.0f

function computer:screen/init_screen
function computer:cycle/stdout/init_ascii

fill 0 0 3 33 0 32 minecraft:smooth_stone
tp @a 17 1 30 facing 17.0 16 4

# Reset mouse click flags
scoreboard players set _left_click alu 0
scoreboard players set _right_click alu 0

clear @a stick[consumable={consume_seconds:1000000000},enchantments={"computer:left_click":1},piercing_weapon={},enchantment_glint_override=false,item_name={text:"Mouse"},lore=[{text:"Point screen and left/right click",color:"blue",italic:false}]]
give @a minecraft:stick[consumable={consume_seconds:1000000000},enchantments={"computer:left_click":1},piercing_weapon={},enchantment_glint_override=false,item_name={text:"Mouse"},lore=[{text:"Point screen and left/right click",color:"blue",italic:false}]]