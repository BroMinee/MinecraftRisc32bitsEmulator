function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fadd.s_test_overflow"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 0
scoreboard players set predecoded alu 1
