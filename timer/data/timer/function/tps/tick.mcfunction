# TPS from the real time: each time the second shown by the time command block (17 -1 27, see
# computer:cycle/time/setup) changes, exactly one real second has passed (to one tick): the game tick
# count is saved then, and the TPS is measured over the last 10 of these seconds
scoreboard players add _tps_ticks Time 1
execute if loaded 17 -1 27 unless block 17 -1 27 minecraft:repeating_command_block run setblock 17 -1 27 minecraft:repeating_command_block{auto:1b,Command:"help me",TrackOutput:1b}

execute unless data storage timer:tps now run return run data modify storage timer:tps now set string block 17 -1 27 LastOutput.text 1 9

execute store success score _tps_edge Time run data modify storage timer:tps now set string block 17 -1 27 LastOutput.text 1 9
execute if score _tps_edge Time matches 1 run function timer:tps/second
