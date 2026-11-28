event_inherited();

with (target)
{
    if (is_player())
    {
        with (o_skill_ico)
        {
            if (is_open && !passive)
            {
                var _kd = scr_get_value_Dmap(skill, "KD") + 2;
                scr_set_kd(skill, "KD", _kd);
                
                with (child_skill)
                    scr_set_kd(skill, "KD", _kd);
            }
        }
    }
    else
    {
        scr_skill_category_change_KD_enemy(id, 2);
    }
}
