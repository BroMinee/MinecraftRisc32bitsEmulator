# |a| >= 1 for float_to_raw_int_bits
data modify storage computer:alu _fk set value 0
execute store result score _fx alu run data get storage computer:alu _fabs 1
execute if score _fx alu matches ..2147483646 run return run function computer:alu/float/float_to_raw_int_bits_normal
data modify storage computer:alu _fk set value -31
execute store result score _fx alu run data get storage computer:alu _fabs 0.0000000004656612873077392578125
execute if score _fx alu matches ..2147483646 run return run function computer:alu/float/float_to_raw_int_bits_normal
data modify storage computer:alu _fk set value -62
execute store result score _fx alu run data get storage computer:alu _fabs 0.00000000000000000021684043449710088680149056017398834228515625
execute if score _fx alu matches ..2147483646 run return run function computer:alu/float/float_to_raw_int_bits_normal
data modify storage computer:alu _fk set value -93
execute store result score _fx alu run data get storage computer:alu _fabs 0.000000000000000000000000000100974195868289511092701256356196637398170423693954944610595703125
execute if score _fx alu matches ..2147483646 run return run function computer:alu/float/float_to_raw_int_bits_normal
data modify storage computer:alu _fk set value -124
execute store result score _fx alu run data get storage computer:alu _fabs 0.0000000000000000000000000000000000000470197740328915003187494614888898271127466222708835008603500682511366903781890869140625
function computer:alu/float/float_to_raw_int_bits_normal
