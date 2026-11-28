if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6071, owner);
    var _bd = 20 + owner.PRC + owner.AGL;
    var _crt = (0.5 * owner.AGL) + (0.5 * owner.STR);
    var _crtd = 2 * owner.PRC;
    var _target;
    
    with (owner)
    {
        force_attack = true;
        Bodypart_Damage += _bd;
        CRT += _crt;
        CRTD += _crtd;
        
        if (other.target.object_index == o_attacked_target)
            _target = 5287;
        else
            _target = scr_shoot_target_miss(other.target, id);
    }
    
    if (_target)
    {
        var _arrow = -4;
        
        with (owner)
        {
            scr_skill_call_passive(6497, id);
            _arrow = scr_throw(_target, false, other.target);
            
            if (_arrow)
            {
                with (_arrow)
                {
                    Body_Part = "head";
                    play_impact = true;
                    is_skill = true;
                }
            }
        }
        
        if (!_arrow)
            event_inherited();
    }
    else
    {
        event_inherited();
    }
}
else
{
    event_inherited();
}
