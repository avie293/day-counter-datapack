# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

# 1: DAY 12, 2: 12, 3: 12 | 14:30, 4: DAY 12 | 14:30
$title @s[tag=!dc_bold,scores={daycounter=1}] actionbar [{"text":"DAY ","color":"$(color)"},{"score":{"name":"$day","objective":"daycounter"}}]
$title @s[tag=!dc_bold,scores={daycounter=2}] actionbar [{"text":"","color":"$(color)"},{"score":{"name":"$day","objective":"daycounter"}}]
$title @s[tag=!dc_bold,scores={daycounter=3}] actionbar [{"text":"","color":"$(color)"},{"score":{"name":"$day","objective":"daycounter"}}," | ",{"score":{"name":"$hour_tens","objective":"daycounter"}},{"score":{"name":"$hour","objective":"daycounter"}},":",{"score":{"name":"$minute_tens","objective":"daycounter"}},{"score":{"name":"$minute","objective":"daycounter"}}]
$title @s[tag=!dc_bold,scores={daycounter=4}] actionbar [{"text":"DAY ","color":"$(color)"},{"score":{"name":"$day","objective":"daycounter"}}," | ",{"score":{"name":"$hour_tens","objective":"daycounter"}},{"score":{"name":"$hour","objective":"daycounter"}},":",{"score":{"name":"$minute_tens","objective":"daycounter"}},{"score":{"name":"$minute","objective":"daycounter"}}]
$title @s[tag=dc_bold,scores={daycounter=1}] actionbar [{"text":"DAY ","color":"$(color)","bold":true},{"score":{"name":"$day","objective":"daycounter"}}]
$title @s[tag=dc_bold,scores={daycounter=2}] actionbar [{"text":"","color":"$(color)","bold":true},{"score":{"name":"$day","objective":"daycounter"}}]
$title @s[tag=dc_bold,scores={daycounter=3}] actionbar [{"text":"","color":"$(color)","bold":true},{"score":{"name":"$day","objective":"daycounter"}}," | ",{"score":{"name":"$hour_tens","objective":"daycounter"}},{"score":{"name":"$hour","objective":"daycounter"}},":",{"score":{"name":"$minute_tens","objective":"daycounter"}},{"score":{"name":"$minute","objective":"daycounter"}}]
$title @s[tag=dc_bold,scores={daycounter=4}] actionbar [{"text":"DAY ","color":"$(color)","bold":true},{"score":{"name":"$day","objective":"daycounter"}}," | ",{"score":{"name":"$hour_tens","objective":"daycounter"}},{"score":{"name":"$hour","objective":"daycounter"}},":",{"score":{"name":"$minute_tens","objective":"daycounter"}},{"score":{"name":"$minute","objective":"daycounter"}}]
