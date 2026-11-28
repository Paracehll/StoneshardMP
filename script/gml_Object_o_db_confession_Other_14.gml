event_inherited();
var _skill_type = value;
var _effect = 6107;

if (_skill_type == "Charge")
    _effect = 6123;
else if (_skill_type == "Maneuver")
    _effect = 6102;
else if (_skill_type == "Spell")
    _effect = 6118;

with (owner)
{
    var _ally_array = scr_enemy_find_ally_target(true, false);
    var _owner = id;
    array_push(_ally_array, id);
    var _length = array_length(_ally_array);
    var _duration = (_length == 1) ? 6 : 3;
    
    for (var i = 0; i < _length; i++)
    {
        with (_ally_array[i])
        {
            scr_effect_create(_effect, _duration, id, _owner, 1, false);
            scr_guiAnimation_ext(x, y, 10643, 1, 1, 0);
            scr_audio_play_at(580);
        }
    }
}

with (target)
{
    scr_guiAnimation_ext(x, y, 13128, 1, 1, 0);
    scr_audio_play_at(637);
}
