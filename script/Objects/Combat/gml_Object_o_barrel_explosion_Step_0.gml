if (sprite_index == s_barrel_explosion)
{
    if (image_index > 2 && !is_execute)
    {
        with (o_skill_aoe_zone)
        {
            if (main_owner == other.id)
                alarm[1] = 1;
        }
        
        instance_create_depth(x, y, 0, o_explosion_hole);
        is_execute = true;
    }
    
    if (image_index >= (image_number - 1))
        instance_destroy();
    
    image_alpha = 1 - (image_index / image_number);
    alpha = image_alpha;
    lumalpha = image_alpha;
}
else if (scr_chance_value(70))
{
    with (instance_create_depth(x + 9, y - 12, 0, o_firemagick_paricle))
    {
        speed = 1 + random(3);
        direction = random_range(0, 45);
        yy = other.ystart + random(6);
    }
}
