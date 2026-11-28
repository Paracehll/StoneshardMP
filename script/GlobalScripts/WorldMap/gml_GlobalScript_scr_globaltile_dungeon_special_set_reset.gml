function scr_globaltile_dungeon_special_set_reset()
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _size = ds_list_size(global.dungeons);
    
    for (var i = 0; i < _size; i += 2)
    {
        var _x = ds_list_find_value(global.dungeons, i);
        var _y = ds_list_find_value(global.dungeons, i + 1);
        
        if (scr_globaltile_dungeon_get("dungeon_type", _x, _y) != "Cave")
        {
            if (scr_globaltile_dungeon_get("dungeon_is_open", _x, _y) && scr_globaltile_dungeon_get("IsSpecial", _x, _y))
            {
                var _boss_alive = scr_globaltile_dungeon_get("boss_alive", _x, _y);
                
                if (_boss_alive)
                {
                    var _timestamp_floor = scr_globaltile_timestamp_get(scr_locationRoomGenerateTagDungeon(2), _x, _y);
                    
                    if (_timestamp_floor != -1 && scr_timeGetPassed(_timestamp_floor, 3) >= 7)
                    {
                        _boss_alive = false;
                        scr_globaltile_dungeon_set("boss_alive", false, _x, _y);
                    }
                }
                
                if (!_boss_alive)
                {
                    var _timestamp = scr_globaltile_dungeon_get("special_dungeon_timestamp", _x, _y);
                    
                    if (_timestamp == -4 || scr_timeGetPassed(_timestamp, 3) >= 1)
                    {
                        if (scr_globaltile_situation_exists_type("negative", _x, _y))
                            scr_characterStatsUpdateAdd("modifierDungeons", 1);
                        
                        scr_characterStatsUpdateAdd("remoteDungeons", 1);
                        scr_globaltile_dungeon_set("dungeon_is_open", false, _x, _y);
                        scr_globaltile_dungeon_delete("special_dungeon_timestamp", _x, _y);
                        scr_dungeon_reset_time(_x, _y);
                    }
                }
            }
        }
    }
}
