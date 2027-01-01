# Place the real time command block (17 -1 27, under the map) if it is not there yet
# It runs "help me" every tick: its LastOutput starts with the current time "[HH:MM:SS]",
# read by cycle/time/read_seconds (time MMIO) and by debug/compute_speed
gamerule command_block_output false
execute unless block 17 -1 27 minecraft:repeating_command_block run setblock 17 -1 27 minecraft:repeating_command_block{auto:1b,Command:"help me",TrackOutput:1b}
forceload add 17 27
