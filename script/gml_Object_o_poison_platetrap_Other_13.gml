event_inherited();
var _smokeArray = [];
var _target = target;

if (_target == -4)
    _target = id;

_smokeArray = scr_create_smoke(5685, _target);
var _length = array_length(_smokeArray);

for (var i = 0; i < _length; i++)
{
    with (_smokeArray[i])
        event_user(0);
}

with (target)
{
    if (scr_chance_value(100 - Poison_Resistance - Nature_Resistance))
    {
        scr_effect_create(5911, irandom_range(5, 10), id);
        
        if (is_player(id))
            scr_stop_player();
    }
}

scr_audio_play_at(1740);
