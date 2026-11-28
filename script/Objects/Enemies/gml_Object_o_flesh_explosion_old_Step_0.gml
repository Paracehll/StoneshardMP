if (sprite_index == death_sprite)
{
    if (image_index > 2 && !is_execute)
    {
        with (o_skill_aoe_zone)
        {
            if (main_owner == other.id)
                alarm[1] = 1;
        }
        
        event_user(2);
        
        repeat ((20 + random(10)) * 2)
        {
            var inst = instance_create_depth(x + irandom_range(3, -3), y + irandom_range(3, -3), 0, o_bloodpart);
            
            with (inst)
            {
                direction = random(360) + random_range(-7, 7);
                speed = 3 + random(5) + random(5 + random(10));
            }
        }
        
        is_execute = true;
    }
    
    if (image_index > (image_number - 1))
        instance_destroy();
}
