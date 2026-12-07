event_inherited();

if (is_open)
{
    var _count = 0;
    
    if (save_counter)
        save_counter--;
    
    if (instance_exists(owner))
    {
        with (o_summoned_entity)
        {
            if (instance_exists(owner))
            {
                if (owner.id == other.owner.id)
                    _count++;
            }
        }
    }
    
    if (_count > 0)
    {
        with (owner)
        {
            scr_temp_incr_atr("Backfire_Damage_Change", -5 * _count, 1, id, id);
            scr_temp_incr_atr("Magic_Power", 10 * _count, 1, id, id);
        }
    }
}
