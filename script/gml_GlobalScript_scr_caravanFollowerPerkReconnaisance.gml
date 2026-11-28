function scr_caravanFollowerPerkReconnaisanceStart()
{
    scr_caravanFollowerPerksSetValue("Reconnaisance", "exploring_time", 12);
    scr_caravanFollowerPerksSetValue("Reconnaisance", "is_activated", true);
    scr_caravanFollowerPerksSetValue("Reconnaisance", "reward_seed", irandom(2147483647));
}

function scr_caravanFollowerPerkReconnaisanceEnd()
{
    scr_caravanFollowerPerksSetValue("Reconnaisance", "is_activated", false);
    scr_caravanFollowerPerksSetValue("Reconnaisance", "perk_kd", 7);
    scr_characterStatsUpdateAdd("scoutingAlda", 1);
    var _steppe_count = 0;
    var _forest_field_count = 0;
    var _player_grid_x = global.playerGridX;
    var _player_grid_y = global.playerGridY;
    
    for (var _i = -6; _i <= 6; _i++)
    {
        for (var _j = -6; _j <= 6; _j++)
        {
            if (_i == 0 && _j == 0)
                continue;
            
            var _x = _player_grid_x + _i;
            var _y = _player_grid_y + _j;
            var _location = __asset_get_index(scr_globaltile_get("room_type", _x, _y));
            
            if (_location == 35 || _location == 36 || _location == 30 || _location == 32)
                _forest_field_count++;
            else if (_location == 31)
                _steppe_count++;
        }
    }
    
    scr_dialogue_reveal_papermap_area(_player_grid_x, _player_grid_y, 0, 6, false);
    scr_dialogue_variable_set("forest_field_count", _forest_field_count);
    scr_dialogue_variable_set("steppe_count", _steppe_count);
}

function scr_caravanFollowerPerkReconnaisancePreyReward()
{
    static _add_loot = function(arg0, arg1)
    {
        var _animal_loot = arg0[0];
        var _animal_loot_size = array_length(_animal_loot);
        
        for (var i = 0; i < _animal_loot_size; i++)
        {
            array_push(arg1, _animal_loot[i]);
            break;
        }
        
        if (array_length(arg0) > 1)
            array_delete(arg0, 0, 1);
        
        return arg1;
    };
    
    var _seed = scr_caravanFollowerPerksGetValue("Reconnaisance", "reward_seed");
    
    if (!is_numeric(_seed))
        _seed = irandom(2147483647);
    
    var _forest_field_count = scr_dialogue_variable_get("forest_field_count") ?? 0;
    var _steppe_count = scr_dialogue_variable_get("steppe_count") ?? 0;
    var _deer_loot = [5110, 5080];
    var _fox_loot = [5111];
    var _squirrel_loot = [5101];
    var _wolf_loot = [5107];
    var _boar_loot = [5099];
    var _moose_loot = [5102, 5085];
    var _bear_loot = [5104, 5094];
    var _troll_loot = [7143];
    var _saiga_loot = [5106];
    var _harpy_loot = [1936, 3066];
    var _bison_loot = [5105];
    var _gulon_loot = [3445];
    
    if (_seed != 0)
        random_set_seed(_seed);
    
    var _slot_count = irandom_range(1, 3);
    var _range = irandom_range(1, 2);
    var _item_array = [];
    
    if (_range == 2)
        array_push(_harpy_loot, 1936, 3066);
    
    _range = irandom_range(0, 1);
    
    if (_range == 1)
        array_push(_harpy_loot, 9648);
    
    var _slot_chances = [scr_chance_value(2 * _forest_field_count), scr_chance_value(0.1 * _forest_field_count), scr_chance_value(0.05 * _forest_field_count), scr_chance_value(0.01 * _forest_field_count), scr_chance_value(2 * _steppe_count), scr_chance_value(0.5 * _steppe_count), scr_chance_value(0.1 * _steppe_count), scr_chance_value(0.05 * _steppe_count)];
    var _loot = [[_deer_loot, _fox_loot, _squirrel_loot, _wolf_loot, _boar_loot], [_moose_loot], [_bear_loot], [_troll_loot], [_saiga_loot], [_harpy_loot], [_bison_loot], [_gulon_loot]];
    _loot[0] = array_shuffle(_loot[0]);
    var _loot_size = array_length(_loot);
    
    for (var i = 0; i < _loot_size; i++)
    {
        if (_slot_chances[i] && _slot_count > 0)
        {
            _slot_count--;
            _item_array = _add_loot(_loot[i], _item_array);
        }
    }
    
    var _item_size = array_length(_item_array);
    
    if (_item_size > 0)
    {
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        {
            for (var i = 0; i < _item_size; i++)
                scr_inventory_add_item(_item_array[i]);
        }
    }
    
    randomize();
}

function scr_caravanFollowerPerkReconnaisanceCooldownExists()
{
    return scr_caravanFollowerPerksGetValue("Reconnaisance", "perk_kd") > 0;
}

function scr_caravanFollowerPerkReconnaisanceIsActive()
{
    if (scr_caravanFollowerPerksGetValue("Reconnaisance", "exploring_time") > 0)
        return true;
    
    return false;
}

function scr_caravanFollowerPerkReconnaisanceCanStart()
{
    if (scr_caravanFollowerPerkReconnaisanceCooldownExists() || scr_caravanFollowerPerksGetValue("Reconnaisance", "is_activated") || scr_caravanFollowerEventAldaHuntCheckActive())
        return false;
    
    return true;
}
