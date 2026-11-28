event_inherited();
var _debuff = choose(5940, 5941, 5916, 5930);
var _duration = 10;

if (_debuff == 5916)
    _duration = 3;

scr_effect_create(_debuff, _duration, target, target);
