function scr_corpseDestroy(arg0 = -4, arg1 = 6)
{
    repeat (14)
        scr_blood_emit(1 + random(2), 3 + random(16), (image_xscale * 180) + random(190), 0);
    
    repeat (arg1 + random(arg1 * 2))
    {
        with (instance_create_depth(x, y, 0, o_corpsepice))
        {
            direction = random(360);
            speed = 4 + random(6);
            
            if (arg0)
                sprite_index = arg0;
            
            image_index = irandom(image_number) - 1;
            image_speed = 0;
        }
    }
    
    instance_destroy();
}
