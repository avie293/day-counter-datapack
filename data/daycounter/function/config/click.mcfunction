# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

# 1: open, 2: next color, 3: bold on or off, 4: close the menu
execute if score @s dc_config matches 2 run scoreboard players add @s dc_color 1
execute if score @s dc_color matches 9.. run scoreboard players set @s dc_color 1
execute if score @s dc_config matches 3 run function daycounter:config/bold

execute if score @s dc_config matches 1..3 run function daycounter:config/open
execute if score @s dc_config matches 4 run dialog clear @s

scoreboard players set @s dc_config 0
