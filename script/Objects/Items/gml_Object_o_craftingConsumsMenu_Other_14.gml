with (consumsContainer)
    contentType = 4769;

var _object = __asset_get_index("o_inv_" + idName);
var _data = ds_map_find_value(global.recipes_consums_data, idName);
var _char_num = 0;
var _target = -4;
var _xp = 0;

if (idName == "bounty_basket_recipe")
{
    var _basket_obj = asset_get_index("o_inv_bounty_basket");
    
    if (_basket_obj != -1)
    {
        var _new_basket = scr_inventory_add_item(_basket_obj, id, -4, true, -4, false);
        
        if (instance_exists(_new_basket))
        {
            with (_new_basket)
            {
                sh_diss = 200;
                _target = id;
                
                if (!scr_inventory_add(other.id, id, [other.consumsContainer]))
                {
                    forced_drop = true;
                    event_user(15);
                    _target = loot_object;
                }
            }
            
            var _size = array_length(item_array);
            
            for (var _i = 0; _i < _size; _i++)
            {
                with (item_array[_i])
                {
                    if (object_index == o_inv_craftkit)
                    {
                        if (!other.workbench)
                        {
                            charge--;
                            
                            if (charge <= 0)
                                scr_item_destroy();
                        }
                    }
                    else if (can_stack && stack >= 2)
                    {
                        stack--;
                        scr_item_stack_build();
                    }
                    else
                    {
                        scr_item_destroy();
                    }
                }
            }
            
            audio_play_sound(snd_skill_craft, 6, 0);
            audio_play_sound(snd_level_up, 6, 0);
            _xp = string_to_real(ds_map_find_value(_data, "XP"));
            var _xp_list = scr_atr("recipesConsumsXpList");
            
            if (instance_exists(o_pass_skill_resourcefulness) && o_pass_skill_resourcefulness.is_open)
                _xp *= 2;
            
            if (ds_list_find_index(_xp_list, "bounty_basket_recipe") < 0)
            {
                ds_list_add(_xp_list, "bounty_basket_recipe");
                _xp *= 5;
            }
        }
    }
    
    _object = 0;
}

if (idName == "caravan_fodder")
{
    _target = scr_craft_forage(true);
    scr_characterStatsUpdateAdd("craftedFodder", 1);
}
else if (idName == "hilda_trinket")
{
    _target = scr_craft_trinket(true);
    
    if (scr_atr("classKey") == "Beastslayer")
        scr_random_speech("craftTrinketHilda");
}
else if (_object)
{
    var _count = max(1, string_to_real(ds_map_find_value(_data, "AMOUNT")));
    
    repeat (_count)
    {
        with (scr_inventory_add_item(_object, id, -4, true, -4, false))
        {
            sh_diss = 200;
            _target = id;
            ds_map_replace(data, "i_index", i_index);
            
            if (!scr_inventory_add(other.id, id, [other.consumsContainer]))
            {
                forced_drop = true;
                event_user(15);
                _target = loot_object;
            }
        }
    }
    
    var _size = array_length(item_array);
    _char_num = 0;
    
    for (var i = 0; i < _size; i++)
    {
        with (item_array[i])
        {
            if (object_index == o_inv_craftkit)
            {
                if (!other.workbench)
                {
                    charge--;
                    
                    if (charge <= 0)
                        scr_item_destroy();
                }
            }
            else if (can_stack && stack >= 2)
            {
                stack--;
                scr_item_stack_build();
            }
            else
            {
                scr_item_destroy();
            }
        }
    }
    
    _xp = string_to_real(ds_map_find_value(_data, "XP"));
    var _list = scr_atr("recipesConsumsXpList");
    
    if (instance_exists(o_pass_skill_resourcefulness) && o_pass_skill_resourcefulness.is_open)
        _xp *= 2;
    
    if (ds_list_find_index(_list, idName) < 0)
    {
        ds_list_add(_list, idName);
        _xp *= 5;
    }
    
    if (ds_map_find_value(_data, "CAT") == "advanced")
    {
        if (scr_atr("classKey") == "Dervish")
            scr_random_speech("craftMahir");
    }
}

with (o_player)
{
    scr_guiAnimation(14428, 1, 1);
    scr_audio_play_at(2170);
}

with (consumsContainer)
    contentType = 4100;

if (_xp > 0)
{
    _xp = scr_get_XP(_xp);
    scr_psy_cap_change("SanityLifestyle", "SanityCraftMax", _xp / 10, 3);
}

scr_actionsLogXP("craft", [scr_actionsLogGetName(5376), scr_actionsLogGetName(_target)], _xp);
scr_characterStatsUpdateAdd("craftedItems", 1);
event_inherited();
