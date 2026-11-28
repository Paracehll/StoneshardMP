if (instance_exists(owner) && instance_exists(target))
{
    var _daze_dur = 0;
    var _stun_dur = 0;
    
    with (target)
    {
        var _daze = scr_instance_exists_in_list(5920);
        var _stun = scr_instance_exists_in_list(5918);
        
        if (_daze && instance_exists(_daze))
            _daze_dur = _daze.duration;
        
        if (_stun && instance_exists(_stun))
            _stun_dur = _stun.duration;
        
        Body_Part_target = scr_choose_body_part("head");
    }
    
    var _wd = 25;
    var _Daze_WD = owner.PRC;
    var _Stun_WD = 5 * owner.PRC;
    var _stagger_chance = 40 + (2 * owner.STR) + (2 * owner.AGL);
    var _crt = 5 + (0.5 * owner.AGL);
    
    with (owner)
    {
        Weapon_Damage += (_wd + (_Stun_WD * _stun_dur) + (_Daze_WD * _daze_dur));
        Stagger_Chance += _stagger_chance;
        CRT += _crt;
    }
}
