function scr_player_pattern_update()
{
    var _is_break = false;
    var _points_melee = 0;
    var _points_range = 0;
    var _points_mage = 0;
    _points_melee += max(global.open_weapon_skills - global.open_ranged_skill, 0);
    _points_melee += global.open_dual_skill;
    _points_melee += global.open_armor_skill;
    
    with (o_armor_slot_parent)
    {
        with (children)
        {
            if (!equipped)
                continue;
            
            var _class = ds_map_find_value_ext(data, "Armor_Type", "n/a");
            
            if (_class == "Heavy" || _class == "Medium")
                _points_melee++;
        }
    }
    
    _is_break = false;
    
    with (o_weapon_slot_parent)
    {
        with (children)
        {
            if (!equipped)
                continue;
            
            if (type == "bow")
                continue;
            
            if (type == "crossbow")
                continue;
            
            if (type == "sling")
                continue;
            
            var _tag = ds_map_find_value_ext(data, "tags", "n/a");
            
            if (string_count("magic", _tag) == 0)
            {
                _points_melee += 3;
                _is_break = true;
            }
        }
        
        if (_is_break)
            break;
    }
    
    _points_range += (global.open_ranged_skill * 2);
    _is_break = false;
    
    with (o_weapon_slot_parent)
    {
        with (children)
        {
            if (!equipped)
                continue;
            
            if (type == "bow" || type == "crossbow" || type == "sling")
            {
                _points_range += 5;
                _is_break = true;
            }
        }
        
        if (_is_break)
            break;
    }
    
    _points_mage += (global.open_spells_offensive * 2);
    
    with (o_armor_slot_parent)
    {
        with (children)
        {
            if (!equipped)
                continue;
            
            var _tag = ds_map_find_value_ext(data, "tags", "n/a");
            
            if (string_count("magic", _tag) > 0)
                _points_mage += 2;
        }
    }
    
    _is_break = false;
    
    with (o_weapon_slot_parent)
    {
        with (children)
        {
            if (!equipped)
                continue;
            
            if (type == "bow")
                continue;
            
            if (type == "crossbow")
                continue;
            
            if (type == "sling")
                continue;
            
            var _tag = ds_map_find_value_ext(data, "tags", "n/a");
            
            if (string_count("magic", _tag) > 0 || string_count("wand", _tag) > 0)
            {
                _points_mage += 5;
                _is_break = true;
            }
        }
        
        if (_is_break)
            break;
    }
    
    scr_player_pattern_define(_points_melee, _points_range, _points_mage);
}

function scr_player_pattern_define(arg0, arg1, arg2)
{
    player_pattern_points_melee = arg0;
    player_pattern_points_range = arg1;
    player_pattern_points_mage = arg2;
    var _points_max = player_pattern_points_range;
    player_pattern = 0;
    
    if (player_pattern_points_mage > _points_max)
    {
        _points_max = player_pattern_points_mage;
        player_pattern = 1;
    }
    
    if (player_pattern_points_melee > _points_max)
    {
        _points_max = player_pattern_points_melee;
        player_pattern = 2;
    }
    
    return player_pattern;
}
