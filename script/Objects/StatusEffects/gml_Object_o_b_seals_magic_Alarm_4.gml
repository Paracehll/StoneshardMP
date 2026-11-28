var _id = -4;
have_duration = true;
var _dur = min(duration + 3, 9);
var _object_index = -4;

if (magic_school == "magic_mastery" && can_change)
{
    _object_index = 6693;
}
else
{
    if (magic_school == "sanguimancy")
        magic_school = "vampire";
    else if (magic_school == "necromancy")
        magic_school = "unholy";
    
    _object_index = __asset_get_index("o_b_magic_" + magic_school);
}

if (_object_index >= 0)
{
    var _play_sound = object_index != _object_index || play_animation;
    
    with (scr_effect_create(_object_index, _dur, target, target, 1, _play_sound))
        magic_school = other.magic_school;
    
    instance_destroy();
}

can_change = true;
play_animation = false;
