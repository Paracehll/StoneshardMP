scr_classInit("perks");

if (global.is_load_game)
{
    with (o_skill_category)
    {
        is_lock = true;
        _size = array_length(skill);
        
        for (var i = 0; i < _size; i++)
        {
            with (skill[i])
            {
                if (!is_enemy_skill)
                    is_lock = true;
            }
        }
    }
    
    var _s_list = global.skillsAllDataList;
    var _size = ds_list_size(_s_list);
    
    for (var i = 0; i < _size; i += 5)
    {
        var _asset = __asset_get_index(ds_list_find_value(_s_list, i));
        var _kd = ds_list_find_value(_s_list, i + 2);
        
        if (_asset > 0)
        {
            with (_asset)
            {
                if (!is_enemy_skill)
                {
                    is_lock = ds_list_find_value(_s_list, i + 3);
                    save_counter = ds_list_find_value(_s_list, i + 4);
                    is_open = ds_list_find_value(_s_list, i + 1);
                    
                    if (!__is_undefined(_kd))
                    {
                        if (_kd > 0)
                            scr_set_kd(skill, "KD", _kd + 2);
                    }
                    
                    if (is_open && !passive)
                        event_user(6);
                }
            }
        }
    }
    
    _size = ds_list_size(skills);
    
    for (var i = 0; i < _size; i++)
    {
        var _list = ds_list_find_value(skills, i);
        var _size_inside = ds_list_size(_list);
        
        for (var j = 0; j < _size_inside; j++)
        {
            var skill_index = ds_list_find_value(_list, j);
            
            if (skill_index != -4)
                ds_list_set(_list, j, __asset_get_index(skill_index));
        }
    }
    
    event_user(0);
    var buff_list = ds_map_find_value(global.characterDataMap, "buffs");
    
    with (o_player)
        loadSelfBuffs(buff_list);
}
else
{
    with (o_skill_category)
    {
        is_lock = true;
        var _size = array_length(skill);
        
        for (var i = 0; i < _size; i++)
        {
            with (skill[i])
            {
                if (!is_enemy_skill)
                    is_lock = true;
            }
        }
    }
    
    if (room != r_p_tutorial)
    {
        scr_create_skill_on_start(6319, 0);
        scr_create_skill_on_start(3317, 9);
        
        if (instance_exists(o_reaver) || instance_exists(o_woodward) || instance_exists(o_beastslayer))
            scr_create_skill_on_start(6422, 8);
    }
}

if (room != r_p_tutorial)
{
    scr_classInit("tiers");
    scr_tier_open("Basic Skills");
    scr_tier_free(5831);
    scr_skill_open_from_array1d(global.survival_tier1);
}

dash_skills = [o_skill_dash_ico.id, o_skill_crippling_lunge_ico.id, o_skill_heroic_charge_ico.id, o_skill_advance_ico.id, o_skill_step_aside_ico.id, o_skill_distracting_shot_ico.id, o_skill_skull_crusher_ico.id];
