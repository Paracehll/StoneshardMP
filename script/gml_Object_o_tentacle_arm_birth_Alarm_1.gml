var _target = -4;

with (o_proselyte_anmarrak_tentacle)
{
    if (owner == other.owner)
        _target = id;
    
    break;
}

with (_target)
    instance_destroy(id);

if (_target)
{
    alarm[1] = 30;
}
else
{
    with (owner)
    {
        spr = 1950;
        scr_audio_play_at(2517);
        sprite_index = spr;
        image_index = 0;
        image_speed = 1;
        is_life = false;
        var _is_player_target = is_player(target);
    }
    
    alarm[2] = 33;
}
