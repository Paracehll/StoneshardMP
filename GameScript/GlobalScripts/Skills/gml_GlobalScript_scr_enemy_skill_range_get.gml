function scr_enemy_skill_range_get(arg0, arg1)
{
    with (arg1)
    {
        if (ds_map_exists(map_skills, arg0))
        {
            var _range = scr_get_value_Dmap(arg0, "Range");
            
            if (scr_get_value_Dmap(arg0, "Bonus_Range") == 1)
                _range = math_round(max(1, ceil(_range)) * ((100 + Bonus_Range) / 100));
            
            return _range;
        }
    }
    
    return -1;
}
