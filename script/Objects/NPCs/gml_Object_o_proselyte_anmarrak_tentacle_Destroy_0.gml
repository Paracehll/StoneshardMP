with (owner)
{
    var _buff = scr_instance_exists_in_list(2928);
    
    with (_buff)
        instance_destroy();
}

if (is_full_destroy)
{
    if (HP < 1)
        scr_audio_play_at(479);
    else
        scr_audio_play_at(199);
}

event_inherited();

if (is_full_destroy)
{
    with (instance_create_depth(x, y, -y + 18, o_simple_animation_object))
    {
        sprite_index = s_tentacle_end;
        
        if (other.HP <= 0)
            sprite_index = s_tentacle_end_death;
    }
    
    with (owner)
    {
        spr = 6215;
        scr_audio_play_at(335);
        sprite_index = spr;
        image_index = 0;
        image_speed = 1;
        is_life = false;
    }
}
