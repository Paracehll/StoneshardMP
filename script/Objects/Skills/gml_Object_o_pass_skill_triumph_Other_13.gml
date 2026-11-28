event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("2hStaff")))
{
    if (is_enemy_skill)
    {
        with (owner)
            scr_map_kd_decrease();
    }
    else
    {
        with (o_skill)
            scr_map_kd_decrease();
        
        with (o_skill_ico)
        {
            if (!passive && is_open)
                scr_map_kd_decrease();
        }
    }
    
    with (owner)
        Manasteal += 50;
}
