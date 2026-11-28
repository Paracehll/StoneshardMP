function scr_rumors_choose(arg0 = "all", arg1 = 14, arg2 = false)
{
    var _rumor_list = __dsDebuggerListCreate();
    
    if (arg0 == "all")
    {
        scr_rumors_find(_rumor_list, "PointOfInterest", arg1);
        scr_rumors_find(_rumor_list, "Bastion", arg1);
        scr_rumors_find(_rumor_list, "Catacombs", arg1);
        scr_rumors_find(_rumor_list, "Crypt", arg1);
        scr_rumors_find(_rumor_list, "Cave", arg1);
    }
    else
    {
        scr_rumors_find(_rumor_list, arg0, arg1);
    }
    
    var _size = ds_list_size(_rumor_list);
    
    if (_size == 0)
    {
        __dsDebuggerListDestroy(_rumor_list);
        return undefined;
    }
    
    var _iteration = 0;
    var _rumor_info = undefined;
    var _rumor_id = undefined;
    var _filtered_rumors = [];
    var _index = _size - 1;
    scr_rumor_fields_reset();
    ds_list_shuffle(_rumor_list);
    
    while (_index >= 0)
    {
        var _location = ds_list_find_value(_rumor_list, _index--);
        
        if (__is_undefined(_location))
            continue;
        
        rumor_x = _location.x;
        rumor_y = _location.y;
        _rumor_info = ds_map_find_value(global.rumors_map, _location.name);
        
        if (__is_undefined(_rumor_info))
            _rumor_info = ds_map_find_value(global.rumors_map, _location.class);
        
        if (__is_undefined(_rumor_info))
            _rumor_info = ds_map_find_value(global.rumors_map, _location.subtype);
        
        if (__is_undefined(_rumor_info) || scr_array_contains(_filtered_rumors, _rumor_info))
            continue;
        
        var _line_info = scr_rumor_get_dialogue_line(id, _rumor_info);
        
        if (__is_undefined(_line_info[1]) && !arg2)
        {
            array_push(_filtered_rumors, _rumor_info);
            continue;
        }
        
        rumor_id = _line_info[0];
        rumor_line = _line_info[1];
        rumor_variant = _line_info[2];
        break;
    }
    
    _rumor_list = __dsDebuggerListDestroy(_rumor_list);
    return rumor_id;
}

function scr_rumor_fields_reset()
{
    rumor_id = undefined;
    rumor_line = undefined;
    rumor_variant = 0;
    rumor_x = 0;
    rumor_y = 0;
}

function scr_rumor_get_dialogue_line(arg0, arg1)
{
    var _rumor_id = arg1[0];
    var _rumor_variants = arg1[1];
    var _npc_name = scr_npc_dialogue_name_tag(arg0);
    var _lines = undefined;
    var _rumor_key = undefined;
    var _variant_index = -1;
    
    if (_rumor_variants > 1)
    {
        var _seq = new Range(1, _rumor_variants).ToRandomSequence();
        
        with (arg0)
        {
            var _seq_size = array_length(_seq);
            
            for (var i = 0; i < _seq_size; i++)
            {
                _variant_index = _seq[i];
                _rumor_key = _rumor_id + string(_variant_index);
                _lines = scr_npc_dialogue_line_get_raw(_rumor_key, sex, town, occupation, _npc_name, faction_key);
                
                if (is_array(_lines))
                    break;
            }
        }
    }
    else
    {
        _variant_index = 1;
        _rumor_key = _rumor_id + string(_variant_index);
        
        with (arg0)
            _lines = scr_npc_dialogue_line_get_raw(_rumor_key, sex, town, occupation, _npc_name, faction_key);
    }
    
    var _line;
    
    if (is_array(_lines))
    {
        var _count = array_length(_lines);
        _line = _count ? _lines[irandom(_count - 1)] : undefined;
    }
    else
    {
        _line = undefined;
    }
    
    return [_rumor_id, _line, _variant_index];
}

function scr_rumors_open(arg0 = owner, arg1 = false)
{
    with (arg0)
    {
        var _rumor_id = rumor_id;
        var _rumor_x = rumor_x;
        var _rumor_y = rumor_y;
        
        if (!is_string(_rumor_id))
            break;
        
        if (__is_undefined(rumor_line))
            arg1 = true;
        
        var _rumor_key = _rumor_id + string(rumor_variant);
        var _text_key = scr_npc_get_rumor_location_title_key(id, _rumor_key, arg1);
        var _text = ds_map_find_value(global.location_titles, _text_key);
        
        if (__is_undefined(_text))
            _text = ds_map_find_value(global.rumor_name, _rumor_key);
        
        if (arg1)
        {
            var _description_key = scr_globaltile_get("Subtype", _rumor_x, _rumor_y, "N/A");
            
            if (!is_string(ds_map_find_value(global.location_titles, _description_key)))
                _description_key = scr_globaltile_get("Class", _rumor_x, _rumor_y);
            
            scr_globalmapRumorSet(_rumor_x, _rumor_y, _rumor_key, _text_key, _description_key);
        }
        else
        {
            var _rumor_name = _rumor_key;
            
            if (__is_undefined(ds_map_find_value(global.rumor_name, _rumor_name)))
                _rumor_name = _text_key;
            
            scr_globalmapRumorSet(_rumor_x, _rumor_y, _rumor_name, "N/A", _rumor_key);
        }
        
        scr_characterStatsUpdateAdd("usedRumors", 1);
        
        with (scr_notificationCreate(15967, ds_list_find_value(global.other_hover, 66), string(_text), room_speed))
            scr_guiLayoutOffsetUpdate(id, (global.cameraWidth - sprite_width) / 2, (global.cameraHeight / 2) - 140);
        
        scr_rumor_fields_reset();
    }
}

function scr_npc_get_rumor_location_title_key(arg0, arg1, arg2 = false)
{
    with (arg0)
    {
        if (__is_undefined(rumor_id))
            return arg1;
        
        var _default = arg1;
        
        if (!arg2)
        {
            var _text = ds_map_find_value(global.rumor_name, arg1);
            
            if (is_string(_text))
                return arg1;
        }
        
        arg1 = scr_globaltile_get("Location", rumor_x, rumor_y);
        
        if (arg1 != -4)
        {
            var _text = ds_map_find_value(global.location_titles, string(arg1));
            
            if (is_string(_text))
                return arg1;
        }
        
        arg1 = scr_globaltile_get("Subtype", rumor_x, rumor_y);
        
        if (arg1 != -4)
        {
            var _text = ds_map_find_value(global.location_titles, string(arg1));
            
            if (is_string(_text))
                return arg1;
        }
        
        arg1 = scr_globaltile_get("Class", rumor_x, rumor_y);
        
        if (arg1 != -4)
        {
            var _text = ds_map_find_value(global.location_titles, string(arg1));
            
            if (is_string(_text))
                return arg1;
        }
        
        return _default;
    }
}

function scr_news_delete()
{
    with (owner)
    {
        if (ds_list_size(news_list) > 0)
            ds_list_delete(news_list, 0);
    }
}

function scr_rumors_init()
{
    static rumor_define = function(arg0, arg1, arg2 = 1)
    {
        var _count;
        
        if (!is_array(arg0))
        {
            arg0 = [arg0];
            _count = 1;
        }
        else
        {
            _count = array_length(arg0);
        }
        
        var i = _count - 1;
        
        while (i >= 0)
        {
            var _location_key = arg0[i];
            ds_map_set(global.rumors_map, _location_key, [arg1, arg2]);
            i--;
        }
    };
    
    global.rumors_map = __dsDebuggerMapCreate();
    rumor_define("Camp", "rumor_camp", 5);
    rumor_define("DeerHuntingGrounds", "rumor_grazingHG", 3);
    rumor_define("SaigaHuntingGrounds", "rumor_grazingHG", 3);
    rumor_define("BoarHuntingGrounds", "rumor_grazingHG", 3);
    rumor_define("BearHuntingGrounds", "rumor_bearHG", 2);
    rumor_define("WolfHuntingGrounds", "rumor_wolfHG", 2);
    rumor_define("MooseHuntingGrounds", "rumor_mooseHG");
    rumor_define("GhoulDen", "rumor_ghoulDen", 2);
    rumor_define("HarpyNest", "rumor_harpyNest");
    rumor_define("CrawlerBurrow", "rumor_crawlerBurrow");
    rumor_define("HornetHive", "rumor_hornetHive");
    rumor_define("WitchsHut", "rumor_witchHut");
    rumor_define("HermitHut", "rumor_hermitHut");
    rumor_define("Leprosy", "rumor_leprosy");
    rumor_define("BanditRuins", "rumor_banditRuins");
    rumor_define("RottenWillow", "rumor_rottenWillow");
    rumor_define("RoadsideInn", "rumor_ralphSons");
    rumor_define("Homestead", "rumor_homestead");
    rumor_define("LootedHomestead", "rumor_homesteadLooted");
    rumor_define("AbandonedHomestead", "rumor_homesteadAbandoned");
    rumor_define("PlagueVillage", "rumor_plagueVillage");
    rumor_define("OldSiegeCamp", "rumor_siegeCamp");
    rumor_define("AbadonedQuarry", "rumor_abandonedQuarry");
    rumor_define("Bastion", "rumor_remoteBastion", 2);
    rumor_define("Abbey", "rumor_abbey");
    rumor_define("Catacombs", "rumor_remoteCatacombs");
    rumor_define("Crypt", "rumor_remoteCrypt");
    rumor_define("OrderPrison", "rumor_orderPrison");
    rumor_define("RunicStones", "rumor_runicStones");
    rumor_define("AbandonedWatermill", "rumor_abandonedWatermill");
    rumor_define("HuntersCabin", "HuntersCabin");
    rumor_define("Cavern", "rumor_cave", 6);
    rumor_define("Spiders", "rumor_cave", 6);
    rumor_define("Owergrown", "rumor_cave", 6);
    rumor_define("MineAbandoned", "rumor_cave", 6);
    rumor_define("CaveBandits", "rumor_mine", 2);
    rumor_define("MineBandits", "rumor_mine", 2);
    global.rumors_map_keys = __dsDebuggerMapCreate();
    var _key = ds_map_find_first(global.rumors_map);
    var _size = ds_map_size(global.rumors_map);
    
    repeat (_size)
    {
        var _value = ds_map_find_value(global.rumors_map, _key);
        var _rumor_key = _value[0];
        var _map_list = ds_map_find_value(global.rumors_map_keys, _rumor_key);
        
        if (__is_undefined(_map_list))
            ds_map_set(global.rumors_map_keys, _rumor_key, [_key]);
        else
            array_push(_map_list, _key);
        
        _key = ds_map_find_next(global.rumors_map, _key);
    }
}

function scr_rumors_find(arg0, arg1, arg2 = 14)
{
    var _town = scr_glmap_getLocation(town);
    var _locationsList = scr_glmap_getLocationByClass(arg1);
    var _size = array_length(_locationsList);
    
    if (_size == 0)
    {
        _locationsList = scr_glmap_getLocationByType(arg1);
        _size = array_length(_locationsList);
    }
    
    if (_size == 0)
    {
        _locationsList = scr_glmap_getLocationBySubType(arg1);
        _size = array_length(_locationsList);
    }
    
    if (_size == 0)
    {
        _locationsList = [scr_glmap_getLocation(arg1)];
        _size = array_length(_locationsList);
    }
    
    for (var i = 0; i < _size; i++)
    {
        var _location = _locationsList[i];
        
        if (__is_undefined(_location))
            continue;
        
        var _location_x = _location.x;
        var _location_y = _location.y;
        
        if (scr_tile_distance_xy(_town.x, _town.y, _location_x, _location_y, true) <= arg2)
        {
            if (scr_globalmapFogGet(_location_x, _location_y) == 0 && !scr_globalmapRumorExists(_location_x, _location_y))
            {
                if (!scr_globaltile_dungeon_exists(_location_x, _location_y) || scr_globaltile_dungeon_get("IsSpecial", _location_x, _location_y))
                {
                    var _rumor_id = ds_map_find_value(global.rumors_map, _location.name);
                    
                    if (__is_undefined(_rumor_id))
                        _rumor_id = ds_map_find_value(global.rumors_map, _location.class);
                    
                    if (__is_undefined(_rumor_id))
                        _rumor_id = ds_map_find_value(global.rumors_map, _location.subtype);
                    
                    if (!__is_undefined(_rumor_id))
                    {
                        if (object_is_ancestor(object_index, o_NPC))
                        {
                            if (ds_list_find_index(rumor_block_list, _rumor_id) < 0)
                                ds_list_add(arg0, _location);
                        }
                        else
                        {
                            ds_list_add(arg0, _location);
                        }
                    }
                }
            }
        }
    }
}
