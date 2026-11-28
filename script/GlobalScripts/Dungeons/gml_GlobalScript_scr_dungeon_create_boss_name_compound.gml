function scr_dungeon_create_boss_name_compound(arg0, arg1)
{
    var _map = __dsDebuggerMapCreate();
    ds_map_set(_map, "name_index", irandom(2147483647));
    ds_map_set(_map, "affix_index", irandom(2147483647));
    ds_map_set(_map, "boss_tier", 1);
    ds_map_set(_map, "faction", "Brigand");
    ds_map_set(_map, "is_noble", false);
    ds_map_set(_map, "is_necromancer", false);
    ds_map_set(_map, "is_hero", false);
    ds_map_set(_map, "is_female", false);
    scr_globaltile_dungeon_set_map("Boss_Name_Compound", _map, arg0, arg1);
    var _boss_type = scr_globaltile_dungeon_get("Boss_Type", arg0, arg1);
    
    var _replace_non_undefined = function(arg0, arg1, arg2)
    {
        if (!__is_undefined(arg2))
            ds_map_replace(arg0, arg1, arg2);
    };
    
    if (is_string(_boss_type) && string_length(_boss_type))
    {
        var _object = __asset_get_index(_boss_type);
        
        if (!object_exists(_object))
        {
            __dsDebuggerMapClear(_map);
            return _map;
        }
        
        var _instance = instance_create_depth(0, 0, 0, _object);
        
        with (_instance)
        {
            _replace_non_undefined(_map, "boss_tier", variable_struct_get(self, "Tier"));
            _replace_non_undefined(_map, "faction", variable_struct_get(self, "faction_key"));
            _replace_non_undefined(_map, "is_noble", variable_struct_get(self, "is_noble"));
            _replace_non_undefined(_map, "is_necromancer", variable_struct_get(self, "is_necromancer"));
            _replace_non_undefined(_map, "is_hero", variable_struct_get(self, "is_hero"));
            _replace_non_undefined(_map, "is_female", variable_struct_get(self, "is_female"));
            instance_destroy_enemy_not_execute();
        }
    }
    else
    {
        __dsDebuggerMapClear(_map);
    }
    
    return _map;
}

function scr_dungeon_get_boss_name(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _map = scr_globaltile_dungeon_get("Boss_Name_Compound", arg0, arg1);
    
    if (!(is_numeric(_map) && ds_exists(_map, ds_type_map)) || ds_map_empty(_map))
    {
        var _legacy_boss_name = scr_globaltile_dungeon_get("Boss_Name", arg0, arg1, "");
        _map = scr_dungeon_create_boss_name_compound(arg0, arg1);
    }
    
    if (!(is_numeric(_map) && ds_exists(_map, ds_type_map)) || ds_map_empty(_map))
        return "";
    
    if (!is_numeric(ds_map_find_value(_map, "boss_tier")) || !is_numeric(ds_map_find_value(_map, "name_index")) || !is_numeric(ds_map_find_value(_map, "affix_index")))
        _map = scr_dungeon_create_boss_name_compound(arg0, arg1);
    
    var _name_index = ds_map_find_value(_map, "name_index");
    var _affix_index = ds_map_find_value(_map, "affix_index");
    var _tier = ds_map_find_value(_map, "boss_tier");
    var _affix_goes_first = false;
    var _use_whitespace = true;
    var _name = "";
    var _affix = "";
    var _name_tag = "male_human";
    var _affix_tag = "brigand_title";
    var _name_list = global.npc_names;
    
    if (global.language == 3 || global.language == 11)
        _use_whitespace = false;
    
    switch (ds_map_find_value(_map, "faction"))
    {
        case "Brigand":
            _affix_tag = ds_map_find_value(_map, "is_noble") ? "noble_title" : "brigand_title";
            break;
        
        case "Undead":
            if (ds_map_find_value(_map, "is_necromancer"))
                _affix_tag = "necromancer_title";
            else if (ds_map_find_value(_map, "is_hero"))
                _affix_tag = "noble_title";
            
            break;
        
        case "Vampire":
            if (_tier < 3)
            {
                if (ds_map_find_value(_map, "is_female"))
                {
                    _name_tag = "female_human";
                    _affix_tag = "proselyte_prefix_fem";
                }
                else
                {
                    _affix_tag = "proselyte_prefix";
                }
                
                _affix_goes_first = true;
            }
            else
            {
                _name_tag = "proselyte_name_prefix";
                _affix_tag = "proselyte_name_suffix";
                _use_whitespace = false;
            }
            
            break;
        
        case "Hive":
            return "";
        
        default:
            assert(false, "Unreachable: {0}", ds_map_find_value(_map, "faction"));
    }
    
    if (_name_tag == "male_human" || _name_tag == "female_human")
        _name = scr_choose_text_between_tag(global.npc_names, _name_tag, false, _name_index);
    else
        _name = scr_miniboss_get_random_title(_name_index, _name_tag);
    
    _affix = scr_miniboss_get_random_title(_affix_index, _affix_tag);
    
    if (global.language == 3 || ((global.language == 11 || global.language == 12) && _affix_tag != "noble_title"))
        _affix_goes_first = true;
    
    if (!is_string(_affix) && _affix == "")
        return _name;
    
    if (_affix_goes_first)
    {
        var _t = _name;
        _name = _affix;
        _affix = _t;
    }
    
    return _use_whitespace ? (_name + " " + _affix) : (_name + _affix);
}

function scr_miniboss_get_random_title(arg0, arg1)
{
    var _list = undefined;
    
    switch (arg1)
    {
        case "brigand_title":
            _list = global.miniboss_brigand_titles;
            break;
        
        case "necromancer_title":
            _list = global.miniboss_necromancer_titles;
            break;
        
        case "hero_title":
            _list = global.miniboss_hero_titles;
            break;
        
        case "noble_title":
            _list = global.miniboss_noble_titles;
            break;
        
        case "proselyte_title":
            _list = global.miniboss_proselyte_titles;
            break;
        
        case "proselyte_prefix":
            _list = global.miniboss_proselyte_prefixes;
            break;
        
        case "proselyte_prefix_fem":
            _list = global.miniboss_proselyte_prefixes_fem;
            break;
        
        case "proselyte_name_prefix":
            _list = global.miniboss_proselyte_name_prefixes;
            break;
        
        case "proselyte_name_suffix":
            _list = global.miniboss_proselyte_name_suffixes;
            break;
    }
    
    var _result = undefined;
    
    if (is_numeric(_list) && ds_exists(_list, ds_type_list))
    {
        var _index = (arg0 % (ds_list_size(_list) - 1)) + 1;
        _result = ds_list_find_value(_list, _index);
    }
    
    return is_string(_result) ? _result : "N/A";
}

function scr_dungeon_miniboss_update_name()
{
    var _name = scr_dungeon_get_boss_name();
    
    if (is_string(_name) && _name != "")
    {
        var _compound = scr_globaltile_dungeon_get("Boss_Name_Compound");
        
        if (!ds_map_empty(_compound))
        {
            if (ds_map_find_value(_compound, "faction") != faction_key)
                exit;
        }
        
        name = _name;
    }
}
