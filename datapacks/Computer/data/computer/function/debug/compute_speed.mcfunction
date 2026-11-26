# Tick 0: setup command block, then wait 2 ticks
tellraw @a [{"text":"[INFO] - ","bold":true,"color":"blue"},{"text":"Performance benchmark started. This may take around 1 minute. Nothing will update from this point onwards, just be patient.","bold":false,"color":"green"}]
forceload add 17 11
setblock 17 1 11 minecraft:repeating_command_block{auto:1b,Command:"help me",TrackOutput:1b}
schedule function computer:debug/__internal/compute_speed_run 2t
