if (instance_exists(owner))
{
    if (!disable)
    {
        with (instance_create_depth(x, y, 0, o_schism_impact))
        {
            angle = other.angle;
            owner = other.owner;
            is_crit = other.is_crit;
            target = other.target;
            is_middle = other.is_middle;
            name = other.name;
            blend = make_colour_rgb(75, 0, 130);
            image_angle = random_range(-15, 15);
            distance_from_middle = other.distance_from_middle;
            visible = false;
            
            if (!audio_is_playing(snd_schism_groundeffect))
                scr_audio_play_at(2342);
        }
    }
}
