# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

execute if entity @s[tag=dc_hidden] run return run tag @s remove dc_hidden
tag @s add dc_hidden
title @s actionbar ""
