# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

execute if score @s dc_style matches 1..4 run scoreboard players operation @s daycounter = @s dc_style
execute if score @s dc_style matches 1..4 run tag @s remove dc_hidden

scoreboard players set @s dc_style 0
dialog clear @s
