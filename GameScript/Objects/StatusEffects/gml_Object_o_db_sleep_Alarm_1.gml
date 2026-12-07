with (target)
{
    if (is_player())
    {
        if (!scr_instance_exists_in_list(5925))
        {
            scr_rest_disable(5376);
            scr_stop_player();
        }
    }
    
    ds_list_add(lock_turn, true);
    ds_list_add(lock_attack, true);
    ds_list_add(lock_skills, true);
    ds_list_add(lock_spells, true);
    ds_list_add(lock_items, true);
}

event_inherited();
