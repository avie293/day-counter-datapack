# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

# Same as dialog/menu.json, but shows whether the counter is hidden
$dialog show @s {"type":"minecraft:multi_action","title":{"text":"Day Counter","color":"gold"},"can_close_with_escape":true,"pause":false,"after_action":"none","columns":1,"body":[{"type":"minecraft:plain_message","contents":{"text":"Personal settings. They only affect you.","color":"gray"},"width":300}],"actions":[{"label":{"text":"Counter settings..."},"width":200,"action":{"type":"minecraft:run_command","command":"trigger dc_config"}},{"label":{"text":"Counter: $(visibility)"},"width":200,"action":{"type":"minecraft:run_command","command":"trigger dc_config set 7"}},{"label":{"translate":"gui.back"},"width":200,"action":{"type":"minecraft:run_command","command":"trigger dc_config set 4"}}]}
