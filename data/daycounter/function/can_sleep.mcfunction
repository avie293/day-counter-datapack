# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

# Beds work at any time in a thunderstorm and a bit longer when it rains
# The predicates need both keys because "condition" became "type" in newer versions
scoreboard players operation $daytime daycounter = $time daycounter
scoreboard players operation $daytime daycounter %= #ticks_per_day daycounter
execute if score $daytime daycounter matches 12523..23477 run return 1
execute if predicate {type:"minecraft:weather_check",condition:"minecraft:weather_check",thundering:true} run return 1
execute if score $daytime daycounter matches 12002..23998 if predicate {type:"minecraft:weather_check",condition:"minecraft:weather_check",raining:true} run return 1
return fail
