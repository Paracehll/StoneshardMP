event_inherited();

if (global.floor_counter == 0 && !o_controller.inhouse)
{
    with (target)
    {
        if (!has_torch && is_neutral && object_is(object_index, 4612))
            scr_enemy_toggle_torch(true);
    }
}

var _night_vision = false;

with (target)
    _night_vision = night_vision;

if (_night_vision)
{
    stage = 0;
    is_hit_chance = false;
    
    with (target)
    {
        var _is_in_light = ds_grid_get_ext(global.__light_grid, grid_x, grid_y, false);
        
        if (!_is_in_light)
            other.is_hit_chance = true;
    }
}
else
{
    var _key = "o_db_dark";
    is_hit_chance = false;
    stage = 1;
    
    if (scr_is_in_dungeon(true) || scr_timeIsInPeriod(0, 0, 4, 0))
    {
        stage = 2;
        _key = "o_db_dark2";
    }
    
    if (key_prev != _key)
    {
        key_prev = _key;
        scr_buff_atr(_key);
        
        with (target)
        {
            if (!is_player())
                break;
            
            var _x = global.playerGridX;
            var _y = global.playerGridY;
            
            if (other.stage == 1)
            {
                if (global.light_player_speech_cd != 0)
                    break;
                
                if (scr_isSafeLocation(_x, _y))
                    break;
                
                if (scr_is_in_dungeon(true))
                    break;
                
                var _speech = "playerDuskPM";
                
                if (scr_timeIsInPeriod(0, 0, 6, 0))
                    _speech = "playerDuskAM";
                
                if (scr_random_speech(_speech))
                    global.light_player_speech_cd = 1400;
            }
            else if (other.stage == 2)
            {
                if (global.light_player_speech_cd != 0)
                    break;
                
                var _dungeon_type = scr_globaltile_get("Subtype");
                var _in_dungeon = scr_is_in_dungeon(true);
                
                if (_in_dungeon)
                {
                    if (_dungeon_type == "Cave")
                        _in_dungeon = false;
                }
                else if (_dungeon_type == "Cave")
                {
                    _in_dungeon = true;
                }
                
                if (!_in_dungeon)
                {
                    if (scr_isSafeLocation(_x, _y) || scr_globaltile_get("Subtype") == "Camp" || scr_caravanPositionGetDistance() == 0)
                        break;
                    
                    if (scr_light_grid_get_cell(x, y) != 0)
                        break;
                    
                    if (scr_random_speech("playerDark"))
                        global.light_player_speech_cd = 1400;
                }
                else
                {
                    if (scr_light_grid_get_cell(x, y) != 0)
                        break;
                    
                    if (scr_random_speech("playerDarkDungeon"))
                        global.light_player_speech_cd = 1400;
                }
            }
        }
    }
    
    var _stage = stage;
    var _data = data;
    
    with (target)
    {
        var _vsn = -3;
        var _is_player_target = is_player(id);
        __dsDebuggerMapClear(_data);
        
        if (_stage == 1)
            _vsn = -3;
        else if (_stage == 2)
            _vsn = -6;
        
        ds_map_add(_data, "currentVSN", _vsn);
        
        if (_stage > 1)
        {
            var _is_in_light = ds_grid_get_ext(global.__light_grid, grid_x, grid_y, false);
            
            if (!_is_in_light)
            {
                other.is_hit_chance = true;
                
                if (_is_player_target)
                    ds_map_add(_data, "Morale_Change", -0.005);
            }
        }
        
        if (!_is_player_target)
            stats_is_change = true;
    }
}
