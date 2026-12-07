event_inherited();

if (is_open && !is_enemy_skill)
{
    with (o_skill_ico)
    {
        if (!passive)
        {
            var _category = scr_get_value_Dmap(skill, "Category");
            
            if (_category != 0)
            {
                if (ds_list_find_index(_category, "Charge") >= 0)
                    Special_Bonus_Range++;
            }
        }
    }
}
