if (instance_exists(owner) && instance_exists(target))
{
    xx = target.x;
    yy = target.y;
    var _hit;
    
    with (owner)
        _hit = scr_skill_attack("2hMace");
    
    if (_hit)
    {
        with (target)
        {
            with (scr_instance_exists_in_list(5920))
                scr_modifer_duration_change(1);
            
            with (scr_instance_exists_in_list(5917))
                scr_modifer_duration_change(1);
            
            with (scr_instance_exists_in_list(5918))
                scr_modifer_duration_change(1);
        }
    }
    
    scr_skill_call_buff(6085, owner);
}

event_inherited();

with (o_player)
    alarm[1] /= 2;
