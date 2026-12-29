data modify storage time:after HHMMSS set string block 17 1 11 LastOutput.text 1 9
setblock 17 1 11 minecraft:air
forceload remove 17 11

data modify storage time:before hh set string storage time:before HHMMSS 0 2
data modify storage time:before mm set string storage time:before HHMMSS 3 5
data modify storage time:before ss set string storage time:before HHMMSS 6 8
data modify storage time:after hh set string storage time:after HHMMSS 0 2
data modify storage time:after mm set string storage time:after HHMMSS 3 5
data modify storage time:after ss set string storage time:after HHMMSS 6 8

scoreboard players set _3600 Time 3600
scoreboard players set _60 Time 60

function computer:debug/__internal/parse_time_to_scores with storage time:before
scoreboard players operation _hh Time *= _3600 Time
scoreboard players operation _mm Time *= _60 Time
scoreboard players operation _hh Time += _mm Time
scoreboard players operation _hh Time += _ss Time
scoreboard players operation _before Time = _hh Time

function computer:debug/__internal/parse_time_to_scores with storage time:after
scoreboard players operation _hh Time *= _3600 Time
scoreboard players operation _mm Time *= _60 Time
scoreboard players operation _hh Time += _mm Time
scoreboard players operation _hh Time += _ss Time
scoreboard players operation _after Time = _hh Time

scoreboard players operation _elapsed Time = _after Time
scoreboard players operation _elapsed Time -= _before Time

scoreboard players set _20 Time 20

scoreboard players operation _cycles Time = cycle stats
scoreboard players operation _cycles Time /= _elapsed Time

scoreboard players operation _cycles_per_tick Time = _cycles Time
scoreboard players operation _cycles_per_tick Time /= _20 Time

tellraw @a [{"text":"[LOG] - ","bold":true,"color":"blue"},{"text":"Elapsed: ","color":"white","bold":false},{"score":{"name":"_elapsed","objective":"Time"},"color":"gold"},{"text": " seconds", "color": "white", "bold":false}]
tellraw @a [{"text":"[LOG] - ","bold":true,"color":"blue"},{"text":"Cycles/s: ","color":"white","bold":false},{"score":{"name":"_cycles","objective":"Time"},"color":"gold"}]
tellraw @a [{"text":"[LOG] - ","bold":true,"color":"blue"},{"text":"Cycles/tick: ","color":"white","bold":false},{"score":{"name":"_cycles_per_tick","objective":"Time"},"color":"gold"}]

setblock 17 1 27 minecraft:repeating_command_block{Command:"/function computer:cycle/do_n_cycles",auto:0b}
setblock 17 2 27 minecraft:lever[face=floor,facing=south,powered=false]
