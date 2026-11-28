if (!(0 || global.playerGridX == -4))
{
    var _dungeon_list_size = ds_list_size(global.dungeons);
    
    for (var i = 0; i < _dungeon_list_size; i += 2)
    {
        var _x = ds_list_find_value(global.dungeons, i);
        var _y = ds_list_find_value(global.dungeons, i + 1);
        var _isSpecial = scr_globaltile_dungeon_get("IsSpecial", _x, _y);
        
        if (scr_globaltile_dungeon_get("dungeon_type", _x, _y) == "Cave")
            _isSpecial = true;
        
        if (!_isSpecial)
        {
            if (!scr_globaltile_dungeon_get("has_contract", _x, _y) && scr_globaltile_dungeon_get("dungeon_is_open", _x, _y) && scr_globaltile_dungeon_get("boss_alive", _x, _y))
            {
                var _owner_village = scr_glmap_getOwnerLocation(_x, _y);
                var _owner_x = _owner_village.x;
                var _owner_y = _owner_village.y;
                var _current_count = scr_globaltile_get("Contract_Current_Count", _owner_x, _owner_y, 0);
                var _max_count = clamp(3 + scr_globaltile_modifier_get("Contract_Availability", _owner_x, _owner_y), 0, 3);
                
                if (_current_count < _max_count)
                {
                    var _dungeon_faction = scr_globaltile_dungeon_get("dungeon_faction", _x, _y);
                    var _dungeon_village = scr_globaltile_dungeon_get("village_type", _x, _y);
                    var _contract = scr_contract_choose(_dungeon_faction, _dungeon_village);
                    
                    if (_contract < 0)
                        _contract = scr_contract_choose(_dungeon_faction, "all", false);
                    
                    if (_contract >= 0)
                        scr_contract_add(_contract, _x, _y);
                    else
                        scr_dungeon_boss_init(-4, "", _x, _y);
                }
            }
        }
        else if (!distance_dungeon_is_init)
        {
            scr_dungeon_boss_init(-4, "", _x, _y);
        }
    }
}
