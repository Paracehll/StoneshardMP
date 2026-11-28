if (instance_exists(target))
{
    with (scr_skill_create_impact(target.x + irandom_range(6, -6), target.y + irandom_range(6, -6), 15058))
    {
        image_angle = random_range(-180, 180);
        image_speed = random_range(0.9, 1.1);
        scr_arcane_particles_spawn(4);
        
        if (other.play_impact)
            scr_audio_play_at(248);
    }
}
else
{
    instance_destroy();
}
