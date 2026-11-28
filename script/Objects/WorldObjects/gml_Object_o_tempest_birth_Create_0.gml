event_inherited();
image_speed = 1;
scr_light_off();
scr_set_lt();
cast_frame = 3;
spell = -4;
is_flying = true;
scr_audio_play_at(370);

create_tempest = function(arg0, arg1, arg2)
{
    with (instance_create_depth(arg0, arg1, 0, o_tempest))
    {
        damage = other.damage;
        owner = other.owner;
        name = other.name;
        target = arg2;
        scr_set_lt();
        is_crit = other.is_crit;
    }
};
