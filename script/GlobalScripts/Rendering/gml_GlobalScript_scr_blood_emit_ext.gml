function scr_blood_emit_ext(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var k = 0.75;
    
    repeat (arg0 * k)
    {
        var dir = random(arg3);
        var inst = instance_create_depth(arg4 + irandom_range(3, -3), arg5 + irandom_range(3, -3), 0, inside_particles);
        
        with (inst)
        {
            direction = arg2 + random_range(-7, 7) + dir;
            speed = (arg1 / 2) + random(arg1);
        }
        
        if (inside_particles == 5765)
        {
            with (inst)
            {
                direct = arg2 > 90 && arg2 < 270;
                direction = (direct * 90) + 40 + random_range(-10, 10);
            }
        }
        
        if (inside_particles == 4843)
        {
            with (inst)
            {
                direct = arg2 > 90 && arg2 < 270;
                direction = (direct * 90) + 60 + random_range(-10, 10);
            }
        }
    }
}
