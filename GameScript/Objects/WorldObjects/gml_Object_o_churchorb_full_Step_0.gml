event_inherited();

if (!instance_exists(o_statueofcontemplation))
    sprite_index = s_churchorb_right;

if (!instance_exists(o_statueofsacrifice))
    sprite_index = s_churchorb_left;

if (reduction)
{
    with (light)
    {
        image_alpha /= 1.2;
        
        if (image_alpha <= 0.1)
        {
            with (o_churchorb_1)
                instance_destroy();
            
            instance_destroy();
        }
    }
}
