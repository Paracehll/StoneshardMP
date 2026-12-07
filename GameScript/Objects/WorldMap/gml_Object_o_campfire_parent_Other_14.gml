if (image_speed != 0)
{
    if (!is_fire)
    {
        event_user(5);
        is_fire = true;
    }
    
    if (visible && campfire)
    {
        var xp = x;
        var yp = y - 14;
        var _particleX = irandom_range(xp - 8, xp + 8);
        var _particleY = irandom_range(yp - 8, yp + 8);
        
        if (scr_chance_value(smokeParticlesChance))
            part_particles_create(global.campsmoke, _particleX, _particleY, global.pt_CampfireSmoke, 1);
        
        if (scr_chance_value(7))
        {
            with (instance_create_depth(x, y, 0, o_campfire_paricle))
            {
                speed = random_range(4, 7);
                direction = random_range(60, 120);
            }
        }
    }
    
    scr_custom_loop_animation(start_frame, image_number, image_speed);
}
else if (is_fire)
{
    event_user(6);
    is_fire = false;
}

with (light)
{
    alpha = lerp(alpha, other.is_fire, 0.3) * other.light_alpha_multiplier;
    lumalpha = alpha;
}
