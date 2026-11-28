if (!is_execute)
{
    with (owner)
    {
        if (object_index == o_small_troll)
        {
            spr = 16373;
            sprite_index = spr;
            image_index = 0;
            image_speed = 1;
            is_life = false;
            scr_audio_play_at(273);
        }
    }
}

event_inherited();
