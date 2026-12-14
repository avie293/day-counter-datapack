# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

scoreboard players set @s dc_color 1
execute unless score @s daycounter matches 1..4 run scoreboard players set @s daycounter 1
