event_inherited();
scr_light_off();
scr_damage_init();
alarm[0] = 1 + irandom(20);
visible = false;
image_speed = 0;
image_xscale = choose(1, -1);
luft = 6;
angle = 0;
len = 0;
depth = -y + 2;
is_created = false;
xx = 0;
yy = 0;

if (!audio_is_playing(snd_skill_tempest_cast_hit))
    scr_audio_play_at(130);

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
