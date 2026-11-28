with (owner)
{
    scr_skill_set_animation(3085, "aether_end");
    scr_set_lt();
    
    if (!audio_is_playing(snd_manticore_primalaether_cast_cast))
        scr_audio_play_at(1653);
    
    with (o_primal_aether)
        alarm[1] = 20;
}

if (instance_exists(o_player) && !instance_exists(o_aether_spellimpact))
{
    with (instance_create_depth(owner.x, owner.y, 0, o_aether_spellimpact))
    {
        owner = other.owner;
        image_angle = point_direction(other.x, other.y, owner.x, owner.y);
        direction = image_angle + 180;
        alarm[0] = 20;
    }
}
