event_inherited();

if (is_open && instance_exists(owner))
{
    if (magic_damage)
    {
        var _buff = scr_instance_exists_in_list(868, owner.buffs);
        
        if (!_buff)
            _buff = scr_effect_create(868, 5, owner, owner);
        
        with (_buff)
        {
            stage = min(15, stage + other.magic_damage);
            duration = 5;
            event_user(5);
        }
    }
    
    if (nature_damage)
    {
        var _buff = scr_instance_exists_in_list(1738, owner.buffs);
        
        if (!_buff)
            _buff = scr_effect_create(1738, 5, owner, owner);
        
        with (_buff)
        {
            stage = min(15, stage + other.nature_damage);
            duration = 5;
            event_user(5);
        }
    }
    
    alarm[5] = 1;
}
