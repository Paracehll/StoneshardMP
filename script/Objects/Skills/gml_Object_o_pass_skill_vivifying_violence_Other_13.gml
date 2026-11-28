event_inherited();

if (is_open)
{
    if (target != -4)
    {
        with (target)
        {
            var _dur = !buffs_is_change;
            
            with (scr_instance_exists_in_list(5920))
                duration = min(duration + 2, 2 + _dur);
            
            with (scr_instance_exists_in_list(5918))
                duration = min(duration + 2, 1 + _dur);
            
            with (scr_instance_exists_in_list(6043))
                duration += (1 + _dur);
            
            with (scr_instance_exists_in_list(5922))
                duration = min(duration + 2, 2 + _dur);
            
            with (scr_instance_exists_in_list(5917))
                duration = min(duration + 2, 2 + _dur);
            
            with (scr_instance_exists_in_list(5930))
                duration += (2 + _dur);
        }
        
        target = -4;
    }
    else
    {
        var _mp = math_round(-6 + owner.WIL);
        
        with (owner)
            scr_restore_mp(id, (_mp * max_mp) / 100, scr_actionsLogGetName(other.id));
    }
}
