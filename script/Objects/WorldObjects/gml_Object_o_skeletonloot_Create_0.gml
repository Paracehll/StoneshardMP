var index = image_index;
event_inherited();
image_index = index;
name = ds_list_find_value(global.inv_text, 12);
can_broke = false;
in_grid = false;
image_speed = 0;
var _dungeonType = scr_globaltile_dungeon_get("dungeon_type");
loot_script_key = "deadBody";

if (_dungeonType == "Cave")
    loot_script_key = "deadBodyCave";
