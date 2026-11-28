with (target)
{
    scr_restore_hp(id, 0.05 * max_hp, scr_actionsLogGetName(other.id));
    
    with (o_debuff)
    {
        if (target == other.id)
        {
            if (alarm[2] == -1 && is_data_exist)
                instance_destroy();
        }
    }
}

event_inherited();
