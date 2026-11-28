event_inherited();

if (is_open && instance_exists(owner))
{
    if (save_counter == 0)
    {
        var _mp = math_round(10 + owner.WIL);
        var _cd = math_round(25 - (0.5 * owner.Vitality));
        
        with (owner)
        {
            if (MP < (max_mp * 0.5))
            {
                scr_restore_mp(id, (max_mp * _mp) / 100, scr_actionsLogGetName(other.id));
                other.save_counter = _cd;
            }
        }
    }
    else
    {
        save_counter--;
    }
}
