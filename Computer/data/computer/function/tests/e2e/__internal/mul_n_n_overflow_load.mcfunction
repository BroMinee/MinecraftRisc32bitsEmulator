data modify storage computer:ram_0 value set value -3913
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 2146467987
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 2146467987
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 1081491
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 33043
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 34668979
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 35684915
data remove storage computer:ram_24 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/mul_n_n_overflow"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 28
scoreboard players set predecoded alu 1
