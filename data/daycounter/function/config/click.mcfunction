# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

# 1: open, 2: next color, 3: bold on or off, 4: close the menu, 5: next style, 6: sleep symbol on or off,
# 7: show or hide the counter from the main menu
execute if score @s dc_config matches 2 run scoreboard players add @s dc_color 1
execute if score @s dc_color matches 17.. run scoreboard players set @s dc_color 1
execute if score @s dc_config matches 3 run function daycounter:config/bold
execute if score @s dc_config matches 5 run scoreboard players add @s daycounter 1
execute if score @s daycounter matches 5.. run scoreboard players set @s daycounter 1
execute if score @s dc_config matches 6 run function daycounter:config/sleep
execute if score @s dc_config matches 7 run function daycounter:config/hide

execute if score @s dc_config matches 4 run dialog clear @s
execute if score @s dc_config matches 7 run function daycounter:menu_open
execute unless score @s dc_config matches 4 if score @s dc_config matches 1..6 run function daycounter:config/open

scoreboard players set @s dc_config 0
