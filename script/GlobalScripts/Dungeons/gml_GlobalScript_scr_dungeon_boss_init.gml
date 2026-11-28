function scr_dungeon_boss_init(arg0 = -4, arg1 = "", arg2 = 0, arg3 = 0, arg4 = true)
{
    var _count_effect = 1;
    var _list = __dsDebuggerListCreate();
    var _miniboss_size = array_length(global.miniboss_type) - 1;
    var _pattern = "Melee";
    var _enemy_array = global.enemy_balance_csv;
    var _enemy_size = array_length(_enemy_array);
    var _is_cave = scr_globaltile_dungeon_get("dungeon_type", arg2, arg3) == "Cave";
    
    if (arg0 == -4)
        arg0 = scr_globaltile_get("dungeon", arg2, arg3);
    
    if (!ds_exists(arg0, ds_type_map))
    {
        print_e("Dungeon data is not provided");
        _list = __dsDebuggerListDestroy(_list);
        return "";
    }
    
    var _dungeon_faction;
    
    if (arg1 == "")
    {
        var _dungeon_faction_object = scr_globaltile_dungeon_get("dungeon_faction", arg2, arg3);
        var _dungeon_danger = scr_globaltile_dungeon_get("dungeon_tier", arg2, arg3);
        _dungeon_faction = scr_faction_get_faction(_dungeon_faction_object);
        arg1 = scr_choose_miniboss_type(_dungeon_danger, _dungeon_faction, _is_cave);
    }
    
    ds_map_replace(arg0, "Boss_Type", arg1);
    
    if (!_is_cave || _dungeon_faction == "Brigand")
    {
        var _mob_index = scr_GetMobParametrSearchIndexSimple("ID");
        var _mob_pattern = scr_GetMobParametrSearchIndexSimple("pattern");
        
        for (var i = 0; i < _enemy_size; i++)
        {
            var _id = _enemy_array[i][_mob_index];
            
            if (_id == arg1)
            {
                _pattern = _enemy_array[i][_mob_pattern];
                break;
            }
        }
        
        while (ds_list_size(_list) < _count_effect)
        {
            var _index = irandom(_miniboss_size);
            _prefix = string(global.miniboss_type[_index][0]);
            var _boss_pattern = string(global.miniboss_type[_index][1]);
            
            if (_boss_pattern == "all" || _boss_pattern == _pattern)
            {
                if (ds_list_find_index(_list, _prefix) == -1)
                    ds_list_add(_list, _prefix);
            }
        }
        
        var _prefix = ds_list_find_value(_list, irandom(ds_list_size(_list) - 1));
        _prefix = scr_choose_text_between_tag(global.miniboss_name, _prefix);
        
        if (arg1 != "" && string_pos(",", string(arg1)) == 0)
            scr_dungeon_create_boss_name_compound(arg2, arg3);
    }
    
    _list = __dsDebuggerListDestroy(_list);
}
