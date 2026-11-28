var _daze_dur = 0;
var _stun_dur = 0;
var _stag_chance = 20 + (2 * owner.AGL) + (2 * owner.STR);

with (target)
{
    var _daze = scr_instance_exists_in_list(5920);
    var _stun = scr_instance_exists_in_list(5918);
    
    if (_daze)
        _daze_dur = _daze.duration;
    
    if (_stun)
        _stun_dur = _stun.duration;
}

var _ap = 5 + (2 * owner.STR);
var _ad = 100;

with (owner)
{
    Armor_Piercing += _ap;
    Armor_Damage += (_ad + (2 * STR * _daze_dur) + (7.5 * STR * _stun_dur));
    Stagger_Chance += _stag_chance;
}
