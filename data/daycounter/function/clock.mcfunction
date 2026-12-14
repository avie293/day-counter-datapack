# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

# Time 0 is 06:00
scoreboard players operation $time daycounter += #sunrise daycounter
scoreboard players operation $time daycounter %= #ticks_per_day daycounter

scoreboard players operation $hour daycounter = $time daycounter
scoreboard players operation $hour daycounter /= #ticks_per_hour daycounter
scoreboard players operation $minute daycounter = $time daycounter
scoreboard players operation $minute daycounter %= #ticks_per_hour daycounter
scoreboard players operation $minute daycounter *= #60 daycounter
scoreboard players operation $minute daycounter /= #ticks_per_hour daycounter

# Scores have no leading zeros, so both digits are shown separately
scoreboard players operation $hour_tens daycounter = $hour daycounter
scoreboard players operation $hour_tens daycounter /= #10 daycounter
scoreboard players operation $hour daycounter %= #10 daycounter
scoreboard players operation $minute_tens daycounter = $minute daycounter
scoreboard players operation $minute_tens daycounter /= #10 daycounter
scoreboard players operation $minute daycounter %= #10 daycounter
