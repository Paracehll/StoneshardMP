function scr_dust_emition(arg0, arg1, arg2, arg3, arg4, arg5)
{
    repeat (arg0)
    {
        with (instance_create_depth(arg4, arg5, 0, o_dust_particle))
        {
            direction = arg2 + random_range(-arg3, arg3);
            speed = random(arg1) + (arg1 / 2);
        }
    }
}
