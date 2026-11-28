event_inherited();

if (can_work)
{
    can_work = false;
    
    if (owner != target)
    {
        var _dmg = scr_damage_with_calc(owner);
        
        if (_dmg)
        {
            with (owner)
                scr_map_kd_decrease();
        }
    }
}
