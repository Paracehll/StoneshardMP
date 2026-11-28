function scr_create_skill_map(arg0, arg1 = UnknownEnum.Value_0)
{
    var _num = scr_array_get_first_index(arg0, global.skills_stat_csv);
    
    if (_num == 0)
        return false;
    
    if (!__is_undefined(ds_map_find_value(map_skills, arg0)))
        return false;
    
    var _is_enemy = object_is_ancestor(object_index, o_enemy);
    
    if (_is_enemy)
    {
        if (is_delete)
            return false;
        
        scr_enemy_skill_add_to_set(arg1, arg0);
    }
    
    if (_is_enemy)
    {
        array_push(skill_id_name, arg0);
        
        if (arg1 == UnknownEnum.Value_0 || arg1 == UnknownEnum.Value_1)
            array_push(skill_active_set, arg0);
    }
    
    var skills = __dsDebuggerMapCreate();
    var obj = string(global.skills_stat_csv[_num][1]);
    
    if (obj == "id")
    {
        ds_map_add(skills, "idName", id);
    }
    else
    {
        ds_map_add(skills, "idName", obj);
        var _ms = string_delete(obj, string_length(obj) - 5, 6);
        ds_map_add(skills, "main_spell", _ms);
    }
    
    if (_is_enemy)
        ds_map_add(skills, "Damage_Multiplier", 1);
    
    ds_map_add(skills, "is_movement", global.skills_stat_csv[_num][10]);
    ds_map_add(skills, "is_missile", false);
    ds_map_add(skills, "Pattern", global.skills_stat_csv[_num][11]);
    ds_map_add(skills, "Class", global.skills_stat_csv[_num][13]);
    ds_map_add(skills, "Bonus_Range", real(global.skills_stat_csv[_num][14]));
    var _tag = global.skills_stat_csv[_num][15];
    ds_map_add(skills, "Branch", string(global.skills_stat_csv[_num][16]));
    var _is_knock = string(global.skills_stat_csv[_num][17]);
    var _is_crime = string(global.skills_stat_csv[_num][18]);
    ds_map_add(skills, "Metacategory", string(global.skills_stat_csv[_num][19]));
    ds_map_add(skills, "FMB", string(global.skills_stat_csv[_num][20]));
    ds_map_add(skills, "AP", global.skills_stat_csv[_num][21]);
    _is_knock = _is_knock == "1";
    ds_map_add(skills, "is_knockback", _is_knock);
    
    if (_is_knock)
        haveKnockbackSkills = true;
    
    _is_crime = _is_crime == 1;
    ds_map_add(skills, "is_crime", _is_crime);
    var _category_list = __dsDebuggerListCreate();
    
    if (global.skills_stat_csv[_num][22] == "1")
        ds_list_add(_category_list, "Attack");
    
    if (global.skills_stat_csv[_num][23] == "1")
        ds_list_add(_category_list, "Stance");
    
    if (global.skills_stat_csv[_num][24] == "1")
        ds_list_add(_category_list, "Charge");
    
    if (global.skills_stat_csv[_num][25] == "1")
        ds_list_add(_category_list, "Maneuver");
    
    if (global.skills_stat_csv[_num][26] == "1")
        ds_list_add(_category_list, "Spell");
    
    ds_map_add_list(skills, "Category", _category_list);
    ds_map_add(skills, "Start_Cast", _tag);
    var _range = string(global.skills_stat_csv[_num][3]);
    
    if (_is_enemy)
    {
        scr_enemy_skill_set_range(arg0, _range, skills);
        
        if (ds_map_find_value(skills, "Branch") == "ranged")
            ranged_skill_learned++;
    }
    else
    {
        var _owner = 5376;
        
        if (instance_exists(owner))
            _owner = owner;
        
        if (_range == "vis")
        {
            ds_map_add(skills, "Range", _owner.VSN);
        }
        else if (_range == "range")
        {
            ds_map_add(skills, "Range", _owner.range);
            is_range = true;
        }
        else
        {
            ds_map_add(skills, "Range", real(_range));
        }
    }
    
    ds_map_add(skills, "Target", string(global.skills_stat_csv[_num][2]));
    ds_map_add(skills, "KD", 0);
    var _kd = real(global.skills_stat_csv[_num][4]);
    ds_map_add(skills, "max_KD", _kd);
    ds_map_add(skills, "max_KD_default", _kd);
    ds_map_add(skills, "MP", real(global.skills_stat_csv[_num][5]));
    ds_map_add(skills, "is_moving_zone", real(global.skills_stat_csv[_num][6]));
    ds_map_add(skills, "duration", real(global.skills_stat_csv[_num][7]));
    ds_map_add(skills, "AOE_Len", real(global.skills_stat_csv[_num][8]));
    ds_map_add(skills, "AOE_Width", real(global.skills_stat_csv[_num][9]));
    ds_map_add(skills, "Tags", global.skills_stat_csv[_num][27]);
    ds_map_add_map(map_skills, arg0, ds_map_clone(skills));
    skills = __dsDebuggerMapDestroy(skills);
    return true;
}

function scr_enemy_skill_set_range(arg0, arg1, arg2)
{
    if (arg1 == "vis")
    {
        ds_map_replace(arg2, "Range", VSN);
    }
    else if (arg1 == "range")
    {
        var _brange = brange;
        
        if (_brange == 1 && weapon == "spear")
            _brange = 2;
        
        ds_map_replace(arg2, "Range", _brange);
    }
    else
    {
        arg1 = real(arg1);
        
        if (weapon == "spear")
        {
            if (arg0 == "Finisher" || arg0 == "Sudden_Strike")
                arg1++;
        }
        
        ds_map_replace(arg2, "Range", arg1);
    }
    
    var _current_range = ds_map_find_value(arg2, "Range");
    
    if (isSlingman && (arg0 == "Distracting_Shot" || arg0 == "Throw_Caltrop" || arg0 == "Throw_Fire_Bomb" || arg0 == "Throw_Acid_Bomb" || arg0 == "Throw_Bee_Bomb"))
    {
        _current_range += 1;
        ds_map_replace(arg2, "Range", _current_range);
    }
    
    ds_map_replace(arg2, "Base_Range", _current_range);
    skill_range = max(skill_range, _current_range);
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
