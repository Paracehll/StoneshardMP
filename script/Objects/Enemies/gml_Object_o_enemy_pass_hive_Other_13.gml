event_inherited();
var _percent_hp;

with (owner)
    _percent_hp = scr_percent_hp(0.01);

with (target)
    FMB += (35 + (_percent_hp * 0.25));
