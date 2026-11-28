event_inherited();

if (image_speed != 0)
{
    var xp = x;
    var yp = y - 14;
    var _particleX = irandom_range(xp - 8, xp + 8);
    var _particleY = irandom_range(yp - 8, yp + 8);
    part_particles_create(global.campsmoke, _particleX, _particleY, global.pt_CampfireSmoke, 1);
    scr_custom_loop_animation(1, image_number, image_speed);
    
    if (scr_chance_value(7))
    {
        with (instance_create_depth(x, y, 0, o_campfire_paricle))
        {
            speed = random_range(4, 7);
            direction = random_range(60, 120);
        }
    }
}

light.alpha = lerp(light.alpha, image_speed, 0.3);
light.lumalpha = light.alpha;
